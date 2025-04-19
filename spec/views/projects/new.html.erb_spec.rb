require 'rails_helper'

RSpec.describe "projects/new", type: :view do
  before(:each) do
    assign(:project, Project.new(
      name: "MyString",
      slug: "MyString",
      description: "MyText",
      team: nil,
      organization: nil,
      status: "MyString",
      priority: "MyString"
    ))
  end

  it "renders new project form" do
    render

    assert_select "form[action=?][method=?]", projects_path, "post" do

      assert_select "input[name=?]", "project[name]"

      assert_select "input[name=?]", "project[slug]"

      assert_select "textarea[name=?]", "project[description]"

      assert_select "input[name=?]", "project[team_id]"

      assert_select "input[name=?]", "project[organization_id]"

      assert_select "input[name=?]", "project[status]"

      assert_select "input[name=?]", "project[priority]"
    end
  end
end
