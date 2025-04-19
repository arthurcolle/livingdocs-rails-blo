require 'rails_helper'

RSpec.describe "teams/edit", type: :view do
  let(:team) {
    Team.create!(
      name: "MyString",
      slug: "MyString",
      description: "MyText",
      organization: nil,
      avatar: "MyString",
      settings: "MyText",
      visibility: "MyString"
    )
  }

  before(:each) do
    assign(:team, team)
  end

  it "renders the edit team form" do
    render

    assert_select "form[action=?][method=?]", team_path(team), "post" do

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
