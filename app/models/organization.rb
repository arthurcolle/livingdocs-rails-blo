class Organization < ApplicationRecord
  include Searchable
  
  searchable_on :name, :slug, :provider_type
  # Associations
  has_many :teams, dependent: :destroy
  has_many :projects, dependent: :destroy
  has_many :knowledge_bases, dependent: :destroy
  has_many :tags, dependent: :destroy
  has_many :activity_logs, dependent: :destroy
  has_many :users
  has_many :ledger_accounts, dependent: :restrict_with_error
  has_many :api_usages, dependent: :nullify
  has_many :llm_models, dependent: :destroy
  has_many :api_keys, dependent: :destroy

  # Validations
  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true
  validates :provider_type, inclusion: { in: %w[openai anthropic cohere mistral google azure own third_party], allow_blank: true }
  
  # Scopes
  scope :providers, -> { where.not(provider_type: nil) }
  scope :by_provider_type, ->(type) { where(provider_type: type) }
  
  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? && name.present? }
  before_validation :set_defaults
  
  # Provider methods
  def provider?
    provider_type.present?
  end
  
  def provider_settings_hash
    return {} unless provider_settings.present?
    JSON.parse(provider_settings) rescue {}
  end
  
  def update_provider_settings(settings_hash)
    current_settings = provider_settings_hash
    merged_settings = current_settings.merge(settings_hash)
    update(provider_settings: merged_settings.to_json)
  end
  
  # Find or create standard provider organizations
  def self.find_or_create_provider(name, provider_type, settings = {})
    slug = name.parameterize
    
    organization = find_or_initialize_by(slug: slug)
    
    if organization.new_record?
      organization.name = name
      organization.provider_type = provider_type
      organization.provider_settings = settings.to_json
      organization.save!
    end
    
    organization
  end
  
  private
  
  def generate_slug
    self.slug = name.parameterize
  end
  
  def set_defaults
    self.provider_settings ||= {}.to_json if provider_type.present?
  end
end
