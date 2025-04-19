class KnowledgeBase < ApplicationRecord
  include Searchable
  
  belongs_to :organization
  belongs_to :team

  # Associations
  has_many :articles, dependent: :destroy
  
  searchable_on :name, :slug, :description, :visibility, :category

  # Validations
  validates :name, presence: true
  validates :slug, presence: true, uniqueness: { scope: :organization_id }
  validates :visibility, inclusion: { in: %w[public team private] }

  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? && name.present? }
  before_validation :set_defaults

  # Scopes
  scope :public_bases, -> { where(visibility: "public") }
  scope :team_bases, -> { where(visibility: "team") }
  scope :private_bases, -> { where(visibility: "private") }

  private

  def generate_slug
    self.slug = name.parameterize
  end

  def set_defaults
    self.visibility ||= "team"
  end
end
