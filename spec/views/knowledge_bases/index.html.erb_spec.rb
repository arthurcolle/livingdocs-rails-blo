require 'rails_helper'

RSpec.describe "knowledge_bases/index", type: :view do
  before(:each) do
    assign(:knowledge_bases, [
      KnowledgeBase.create!(
        name: "Name",
        slug: "Slug",
        description: "MyText",
        organization: nil,
        team: nil,
        visibility: "Visibility",
        category: "Category",
        tags: "Tags"
      ),
      KnowledgeBase.create!(
        name: "Name",
        slug: "Slug",
        description: "MyText",
        organization: nil,
        team: nil,
        visibility: "Visibility",
        category: "Category",
        tags: "Tags"
      )
    ])
  end

  it "renders a list of knowledge_bases" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Slug".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Visibility".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Category".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Tags".to_s), count: 2
  end
end
