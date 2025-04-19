require 'rails_helper'

RSpec.describe "knowledge_bases/new", type: :view do
  before(:each) do
    assign(:knowledge_basis, KnowledgeBase.new(
      name: "MyString",
      slug: "MyString",
      description: "MyText",
      organization: nil,
      team: nil,
      visibility: "MyString",
      category: "MyString",
      tags: "MyString"
    ))
  end

  it "renders new knowledge_base form" do
    render

    assert_select "form[action=?][method=?]", knowledge_bases_path, "post" do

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
