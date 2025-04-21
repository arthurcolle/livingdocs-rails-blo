require 'rails_helper'

RSpec.describe "navbar_groups/new", type: :view do
  before(:each) do
    assign(:navbar_group, NavbarGroup.new(
      name: "MyString",
      position: 1
    ))
  end

  it "renders new navbar_group form" do
    render

    assert_select "form[action=?][method=?]", navbar_groups_path, "post" do

      assert_select "input[name=?]", "navbar_group[name]"

      assert_select "input[name=?]", "navbar_group[position]"
    end
  end
end
