require 'rails_helper'

RSpec.describe "knowledge_bases/edit", type: :view do
  let(:knowledge_basis) {
    KnowledgeBase.create!(
      name: "MyString",
      slug: "MyString",
      description: "MyText",
      organization: nil,
      team: nil,
      visibility: "MyString",
      category: "MyString",
      tags: "MyString"
    )
  }

  before(:each) do
    assign(:knowledge_basis, knowledge_basis)
  end

  it "renders the edit knowledge_base form" do
    render

    assert_select "form[action=?][method=?]", knowledge_base_path(knowledge_basis), "post" do

      assert_select "input[name=?]", "knowledge_base[name]"

      assert_select "input[name=?]", "knowledge_base[slug]"

      assert_select "textarea[name=?]", "knowledge_base[description]"

      assert_select "input[name=?]", "knowledge_base[organization_id]"

      assert_select "input[name=?]", "knowledge_base[team_id]"

      assert_select "input[name=?]", "knowledge_base[visibility]"

      assert_select "input[name=?]", "knowledge_base[category]"

      assert_select "input[name=?]", "knowledge_base[tags]"
    end
  end
end
