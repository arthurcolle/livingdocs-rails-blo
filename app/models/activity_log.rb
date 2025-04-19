class ActivityLog < ApplicationRecord
  belongs_to :organization
  belongs_to :user

  # Validations
  validates :action, presence: true

  # Polymorphic association methods
  def actor
    return nil unless actor_type.present? && actor_id.present?

    actor_type.constantize.find_by(id: actor_id)
  rescue NameError
    nil
  end

  def target
    return nil unless target_type.present? && target_id.present?

    target_type.constantize.find_by(id: target_id)
  rescue NameError
    nil
  end

  # Helper methods
  def set_actor(obj)
    self.actor_type = obj.class.name
    self.actor_id = obj.id
  end

  def set_target(obj)
    self.target_type = obj.class.name
    self.target_id = obj.id
  end

  # Scopes
  scope :recent, -> { order(created_at: :desc) }
  scope :by_action, ->(action) { where(action: action) }
  scope :by_user, ->(user_id) { where(user_id: user_id) }

  # Class methods for logging activities
  def self.log(action, actor, target, user, organization, metadata = {})
    create(
      action: action,
      actor_type: actor.class.name,
      actor_id: actor.id,
      target_type: target.present? ? target.class.name : nil,
      target_id: target.present? ? target.id : nil,
      user: user,
      organization: organization,
      metadata: metadata.to_json
    )
  end
end
