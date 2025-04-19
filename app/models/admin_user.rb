class AdminUser < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable,
         :recoverable, :rememberable, :validatable

  # Validations
  validates :api_token, uniqueness: true, allow_blank: true

  # Callbacks
  before_create :generate_api_token

  # Methods
  def generate_api_token
    loop do
      self.api_token = SecureRandom.hex(24)
      break unless AdminUser.exists?(api_token: api_token)
    end
  end

  def regenerate_api_token!
    generate_api_token
    save!
  end

  def clear_api_token!
    update!(api_token: nil)
  end
end
