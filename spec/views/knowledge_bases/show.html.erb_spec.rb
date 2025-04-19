require 'rails_helper'

RSpec.describe "knowledge_bases/show", type: :view do
  before(:each) do
    assign(:knowledge_basis, KnowledgeBase.create!(
      name: "Name",
      slug: "Slug",
      description: "MyText",
      organization: nil,
      team: nil,
      visibility: "Visibility",
      category: "Category",
      tags: "Tags"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Slug/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(/Visibility/)
    expect(rendered).to match(/Category/)
    expect(rendered).to match(/Tags/)
  end
end
