class Tag < ApplicationRecord
  belongs_to :organization

  # Associations
  has_many :article_taggings, dependent: :destroy
  has_many :articles, through: :article_taggings

  # Validations
  validates :name, presence: true
  validates :slug, presence: true, uniqueness: { scope: :organization_id }

  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? && name.present? }

  # Scopes
  scope :popular, -> { order(usage_count: :desc) }

  # Increment usage count
  def increment_usage_count
    update_column(:usage_count, usage_count + 1)
  end

  private

  def generate_slug
    self.slug = name.parameterize
  end
end
