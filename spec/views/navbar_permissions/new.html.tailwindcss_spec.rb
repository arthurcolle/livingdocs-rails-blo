require 'rails_helper'

RSpec.describe "navbar_permissions/new", type: :view do
  before(:each) do
    assign(:navbar_permission, NavbarPermission.new(
      navbar_item: nil,
      role: "MyString",
      allowed: false
    ))
  end

  it "renders new navbar_permission form" do
    render

    assert_select "form[action=?][method=?]", navbar_permissions_path, "post" do

      assert_select "input[name=?]", "navbar_permission[navbar_item_id]"

      assert_select "input[name=?]", "navbar_permission[role]"

      assert_select "input[name=?]", "navbar_permission[allowed]"
    end
  end
end
