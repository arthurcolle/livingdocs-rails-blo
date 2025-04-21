require 'rails_helper'

RSpec.describe "navbar_permissions/index", type: :view do
  before(:each) do
    assign(:navbar_permissions, [
      NavbarPermission.create!(
        navbar_item: nil,
        role: "Role",
        allowed: false
      ),
      NavbarPermission.create!(
        navbar_item: nil,
        role: "Role",
        allowed: false
      )
    ])
  end

  it "renders a list of navbar_permissions" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Role".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(false.to_s), count: 2
  end
end
