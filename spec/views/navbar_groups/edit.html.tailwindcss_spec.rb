require 'rails_helper'

RSpec.describe "navbar_groups/edit", type: :view do
  let(:navbar_group) {
    NavbarGroup.create!(
      name: "MyString",
      position: 1
    )
  }

  before(:each) do
    assign(:navbar_group, navbar_group)
  end

  it "renders the edit navbar_group form" do
    render

    assert_select "form[action=?][method=?]", navbar_group_path(navbar_group), "post" do

      assert_select "input[name=?]", "navbar_group[name]"

      assert_select "input[name=?]", "navbar_group[position]"
    end
  end
end
