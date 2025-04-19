class Comment < ApplicationRecord
  belongs_to :article
  belongs_to :user
  belongs_to :parent_comment, class_name: "Comment", optional: true

  # Associations
  has_many :replies, class_name: "Comment", foreign_key: "parent_comment_id", dependent: :destroy

  # Validations
  validates :content, presence: true
  validates :status, inclusion: { in: %w[active hidden deleted] }

  # Callbacks
  before_validation :set_defaults

  # Scopes
  scope :root_comments, -> { where(parent_comment_id: nil) }
  scope :active, -> { where(status: "active") }

  private

  def set_defaults
    self.status ||= "active"
  end
end
