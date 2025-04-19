require 'rails_helper'

RSpec.describe AdminUser, type: :model do
  describe 'validations' do
    it { should validate_uniqueness_of(:api_token).allow_blank }
  end
  
  describe 'callbacks' do
    it 'generates an API token on creation' do
      admin = AdminUser.create(email: 'test@example.com', password: 'password')
      expect(admin.api_token).to be_present
    end
  end
  
  describe '#regenerate_api_token!' do
    it 'changes the API token' do
      admin = AdminUser.create(email: 'test@example.com', password: 'password')
      old_token = admin.api_token
      
      admin.regenerate_api_token!
      
      expect(admin.api_token).not_to eq(old_token)
    end
  end
  
  describe '#clear_api_token!' do
    it 'removes the API token' do
      admin = AdminUser.create(email: 'test@example.com', password: 'password')
      
      admin.clear_api_token!
      
      expect(admin.api_token).to be_nil
    end
  end
end