require 'rails_helper'

RSpec.describe CodeChange, type: :model do
  describe 'associations' do
    it { should belong_to(:admin_user) }
  end

  describe 'validations' do
    it { should validate_presence_of(:path) }
    it { should validate_presence_of(:change_type) }
    it { should validate_inclusion_of(:change_type).in_array(%w(create update)) }
  end
  
  describe 'scopes' do
    let(:admin) { create(:admin_user) }
    
    before do
      create(:code_change, path: 'app/models/user.rb', admin_user: admin, change_type: 'update', created_at: 2.days.ago)
      create(:code_change, path: 'app/controllers/users_controller.rb', admin_user: admin, change_type: 'update', created_at: 1.day.ago)
    end
    
    describe '.recent' do
      it 'returns changes in descending order of creation' do
        expect(CodeChange.recent.first.path).to eq('app/controllers/users_controller.rb')
      end
    end
    
    describe '.by_path' do
      it 'returns changes matching the path pattern' do
        expect(CodeChange.by_path('model').count).to eq(1)
        expect(CodeChange.by_path('model').first.path).to eq('app/models/user.rb')
      end
    end
  end
  
  describe '#file_extension' do
    it 'returns the file extension without the dot' do
      change = build(:code_change, path: 'app/models/user.rb')
      expect(change.file_extension).to eq('rb')
    end
  end
  
  describe '#file_type' do
    it 'returns the file type for Ruby files' do
      change = build(:code_change, path: 'app/models/user.rb')
      expect(change.file_type).to eq('Ruby')
    end
    
    it 'returns the file type for JavaScript files' do
      change = build(:code_change, path: 'app/assets/javascripts/users.js')
      expect(change.file_type).to eq('JavaScript')
    end
    
    it 'returns the file type for CSS files' do
      change = build(:code_change, path: 'app/assets/stylesheets/users.css')
      expect(change.file_type).to eq('Stylesheet')
    end
  end
  
  describe '#diff' do
    it 'returns nil if previous_content is nil' do
      change = build(:code_change, previous_content: nil, new_content: 'new content')
      expect(change.diff).to be_nil
    end
    
    it 'returns nil if new_content is nil' do
      change = build(:code_change, previous_content: 'old content', new_content: nil)
      expect(change.diff).to be_nil
    end
    
    it 'returns the HTML diff when both contents are present' do
      change = build(:code_change, previous_content: 'old content', new_content: 'new content')
      expect(change.diff).to be_present
      expect(change.diff).to include('old content')
      expect(change.diff).to include('new content')
    end
  end
end