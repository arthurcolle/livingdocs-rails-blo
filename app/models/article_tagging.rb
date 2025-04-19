class ArticleTagging < ApplicationRecord
  belongs_to :article
  belongs_to :tag
  belongs_to :user

  # Validations
  validates :article_id, uniqueness: { scope: :tag_id }

  # Callbacks
  after_create :increment_tag_usage_count

  private

  def increment_tag_usage_count
    tag.increment_usage_count if tag.present?
  end
end
