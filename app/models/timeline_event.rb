class TimelineEvent < ApplicationRecord
  belongs_to :user

  # Validations
  validates :title, presence: true
  validates :event_type, presence: true
  validates :happened_at, presence: true

  # Polymorphic association methods
  def object
    return nil unless object_type.present? && object_id.present?

    object_type.constantize.find_by(id: object_id)
  rescue NameError
    nil
  end

  def set_object(obj)
    self.object_type = obj.class.name
    self.object_id = obj.id
  end

  # Callbacks
  before_validation :set_defaults

  # Scopes
  scope :recent, -> { order(happened_at: :desc) }
  scope :by_type, ->(type) { where(event_type: type) }

  private

  def set_defaults
    self.happened_at ||= Time.current
  end
end
