class Article < ApplicationRecord
  include Searchable
  
  belongs_to :knowledge_base
  belongs_to :user

  # Associations
  has_many :comments, dependent: :destroy
  has_many :article_taggings, dependent: :destroy
  has_many :tags, through: :article_taggings
  
  searchable_on :title, :content, :summary, :status

  # Validations
  validates :title, presence: true
  validates :slug, presence: true, uniqueness: { scope: :knowledge_base_id }
  validates :status, inclusion: { in: %w[draft published archived] }

  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? && title.present? }
  before_validation :set_defaults

  # Scopes
  scope :published, -> { where(status: "published") }
  scope :drafts, -> { where(status: "draft") }
  scope :archived, -> { where(status: "archived") }
  scope :popular, -> { order(view_count: :desc) }

  # Track view count
  def increment_view_count
    update_column(:view_count, view_count + 1)
  end

  private

  def generate_slug
    self.slug = title.parameterize
  end

  def set_defaults
    self.status ||= "draft"
    self.view_count ||= 0
    self.upvotes ||= 0
  end
end
