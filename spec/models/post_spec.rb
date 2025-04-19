require 'rails_helper'

RSpec.describe Post, type: :model do
  describe 'associations' do
    it { should belong_to(:user) }
  end

  describe 'validations' do
    it { should validate_presence_of(:title) }
    it { should validate_length_of(:title).is_at_least(3).is_at_most(100) }
    it { should validate_presence_of(:body) }
    it { should validate_length_of(:body).is_at_least(10) }
  end

  describe 'creation' do
    let(:user) { create(:user) }
    
    it 'can be created with valid attributes' do
      post = Post.new(
        title: 'Test Post',
        body: 'This is a test post with enough content to pass validation.',
        user: user
      )
      expect(post).to be_valid
    end
  end
end