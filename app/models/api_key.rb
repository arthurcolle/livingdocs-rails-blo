class ApiKey < ApplicationRecord
  belongs_to :organization, optional: true
  belongs_to :user, optional: true
  
  # Validations
  validates :name, presence: true
  validates :key, presence: true, uniqueness: true
  validates :status, inclusion: { in: %w[active revoked expired] }
  validate :organization_or_user_present
  
  # Scopes
  scope :active, -> { where(status: 'active').where('expires_at IS NULL OR expires_at > ?', Time.current) }
  scope :revoked, -> { where(status: 'revoked') }
  scope :expired, -> { where('expires_at < ?', Time.current) }
  
  # Callbacks
  before_validation :generate_key, on: :create, if: -> { key.blank? }
  before_validation :set_defaults
  
  # Methods
  def expired?
    expires_at.present? && expires_at < Time.current
  end
  
  def revoke!
    update(status: 'revoked')
  end
  
  def active?
    status == 'active' && !expired?
  end
  
  def touch_last_used
    update_column(:last_used_at, Time.current)
  end
  
  def scopes_array
    return [] unless scopes.present?
    JSON.parse(scopes) rescue []
  end
  
  def has_scope?(scope)
    scopes_array.include?(scope)
  end
  
  # Class methods
  def self.lookup(key)
    active.find_by(key: key)
  end
  
  def self.generate_unique_key(length = 32)
    loop do
      key = SecureRandom.hex(length / 2) # Each hex character is 4 bits
      break key unless exists?(key: key)
    end
  end
  
  private
  
  def generate_key
    self.key = self.class.generate_unique_key
  end
  
  def set_defaults
    self.status ||= 'active'
    self.scopes ||= [].to_json
  end
  
  def organization_or_user_present
    if organization.blank? && user.blank?
      errors.add(:base, "Either organization or user must be present")
    end
  end
end
