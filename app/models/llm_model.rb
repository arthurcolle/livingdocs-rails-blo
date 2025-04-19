class LlmModel < ApplicationRecord
  include Searchable
  
  searchable_on :name, :slug, :model_type, :status
  
  belongs_to :organization
  
  # Associations
  has_many :api_usages, foreign_key: :model, primary_key: :slug
  
  # Validations
  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true
  validates :model_type, presence: true, inclusion: { in: %w[text chat embedding image audio video multimodal] }
  validates :context_window, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true
  validates :max_tokens_input, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true
  validates :max_tokens_output, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true
  validates :input_price_per_token, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :output_price_per_token, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :status, inclusion: { in: %w[active deprecated unavailable] }
  
  # Scopes
  scope :active, -> { where(status: 'active') }
  scope :by_type, ->(type) { where(model_type: type) }
  scope :by_provider, ->(organization_id) { where(organization_id: organization_id) }
  
  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? && name.present? }
  before_validation :set_defaults
  
  # Instance methods
  def calculate_cost(input_tokens, output_tokens = 0)
    input_cost = input_tokens * (input_price_per_token || 0)
    output_cost = output_tokens * (output_price_per_token || 0)
    input_cost + output_cost
  end
  
  def capabilities_hash
    return {} unless capabilities.present?
    JSON.parse(capabilities) rescue {}
  end
  
  def settings_hash
    return {} unless settings.present?
    JSON.parse(settings) rescue {}
  end
  
  # Class methods for finding models
  def self.find_by_name_or_slug(identifier)
    where("name = ? OR slug = ?", identifier, identifier).first
  end
  
  private
  
  def generate_slug
    # Create a slug based on organization slug and model name
    provider_slug = organization&.slug || 'unknown'
    self.slug = "#{provider_slug}-#{name.parameterize}"
  end
  
  def set_defaults
    self.status ||= 'active'
    self.capabilities ||= {}.to_json
    self.settings ||= {}.to_json
  end
end
