require 'rails_helper'

RSpec.describe Prompt, type: :model do
  describe "validations" do
    it { should validate_presence_of(:title) }
    it { should validate_length_of(:title).is_at_least(3).is_at_most(100) }
    it { should validate_presence_of(:body) }
  end

  describe "associations" do
    it { should belong_to(:user) }
  end
  
  describe "scopes" do
    it "orders by most recent first" do
      user = User.create!(email: "test@example.com", password: "password", password_confirmation: "password")
      older_prompt = Prompt.create!(title: "Older Prompt", body: "Older body", user: user, created_at: 2.days.ago)
      newer_prompt = Prompt.create!(title: "Newer Prompt", body: "Newer body", user: user, created_at: 1.day.ago)
      
      expect(Prompt.recent).to eq([newer_prompt, older_prompt])
    end
  end
end
