require 'rails_helper'

RSpec.describe "projects/edit", type: :view do
  let(:project) {
    Project.create!(
      name: "MyString",
      slug: "MyString",
      description: "MyText",
      team: nil,
      organization: nil,
      status: "MyString",
      priority: "MyString"
    )
  }

  before(:each) do
    assign(:project, project)
  end

  it "renders the edit project form" do
    render

    assert_select "form[action=?][method=?]", project_path(project), "post" do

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
