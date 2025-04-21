require 'rails_helper'

RSpec.describe "navbar_permissions/edit", type: :view do
  let(:navbar_permission) {
    NavbarPermission.create!(
      navbar_item: nil,
      role: "MyString",
      allowed: false
    )
  }

  before(:each) do
    assign(:navbar_permission, navbar_permission)
  end

  it "renders the edit navbar_permission form" do
    render

    assert_select "form[action=?][method=?]", navbar_permission_path(navbar_permission), "post" do

      assert_select "input[name=?]", "navbar_permission[navbar_item_id]"

      assert_select "input[name=?]", "navbar_permission[role]"

      assert_select "input[name=?]", "navbar_permission[allowed]"
    end
  end
end
