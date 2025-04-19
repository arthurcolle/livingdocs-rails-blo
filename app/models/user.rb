class User < ApplicationRecord
  include Searchable
  
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, omniauth_providers: [ :google_oauth2 ]
         
  searchable_on :username, :email

  # Associations
  belongs_to :organization, optional: true
  has_many :prompts, dependent: :destroy
  has_many :posts, dependent: :destroy
  has_many :agents, dependent: :destroy
  has_many :articles, dependent: :nullify
  has_many :comments, dependent: :destroy
  has_many :timeline_events, dependent: :nullify
  has_many :activity_logs
  has_many :ledger_accounts, dependent: :restrict_with_error
  has_many :api_usages, dependent: :nullify
  has_many :file_uploads, dependent: :destroy
  has_one_attached :avatar

  # Validations
  validates :api_token, uniqueness: true, allow_blank: true

  # Callbacks
  before_create :generate_api_token

  # Admin roles
  def admin?
    admin == true
  end

  # Agent permissions
  def can_run_agents?
    # By default, all users can run agents
    # You can implement restrictions based on subscription plans, etc.
    true
  end

  # Get username from email or fallback to ID
  def username
    self[:username].presence || email.split("@").first
  end

  # API token management
  def generate_api_token
    return if api_token.present?

    loop do
      self.api_token = SecureRandom.hex(24)
      break unless User.exists?(api_token: api_token)
    end
  end

  def regenerate_api_token!
    old_token = api_token
    generate_api_token
    save!
    Rails.logger.info("Regenerated API token for User ##{id}: #{old_token} -> #{api_token}")
  end

  def clear_api_token!
    update!(api_token: nil)
    Rails.logger.info("Cleared API token for User ##{id}")
  end
end
