require 'rails_helper'

RSpec.describe "teams/new", type: :view do
  before(:each) do
    assign(:team, Team.new(
      name: "MyString",
      slug: "MyString",
      description: "MyText",
      organization: nil,
      avatar: "MyString",
      settings: "MyText",
      visibility: "MyString"
    ))
  end

  it "renders new team form" do
    render

    assert_select "form[action=?][method=?]", teams_path, "post" do

      assert_select "input[name=?]", "team[name]"

      assert_select "input[name=?]", "team[slug]"

      assert_select "textarea[name=?]", "team[description]"

      assert_select "input[name=?]", "team[organization_id]"

      assert_select "input[name=?]", "team[avatar]"

      assert_select "textarea[name=?]", "team[settings]"

      assert_select "input[name=?]", "team[visibility]"
    end
  end
end
