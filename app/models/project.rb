class Project < ApplicationRecord
  include Searchable
  
  searchable_on :name, :slug, :description, :status, :priority
  
  belongs_to :team
  belongs_to :organization

  # Associations
  has_many :timeline_events, dependent: :destroy

  # Validations
  validates :name, presence: true
  validates :slug, presence: true, uniqueness: { scope: :organization_id }
  validates :status, presence: true

  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? && name.present? }

  # Scopes
  scope :active, -> { where(status: "active") }
  scope :completed, -> { where(status: "completed") }
  scope :upcoming, -> { where("start_date > ?", Date.today) }

  private

  def generate_slug
    self.slug = name.parameterize
  end
end
