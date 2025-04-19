class Team < ApplicationRecord
  include Searchable
  
  searchable_on :name, :slug, :description, :visibility
  
  belongs_to :organization

  # Associations
  has_many :projects, dependent: :destroy
  has_many :knowledge_bases, dependent: :destroy

  # Validations
  validates :name, presence: true
  validates :slug, presence: true, uniqueness: { scope: :organization_id }

  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? && name.present? }

  private

  def generate_slug
    self.slug = name.parameterize
  end
end
