require 'rails_helper'

RSpec.describe "navbar_permissions/show", type: :view do
  before(:each) do
    assign(:navbar_permission, NavbarPermission.create!(
      navbar_item: nil,
      role: "Role",
      allowed: false
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/Role/)
    expect(rendered).to match(/false/)
  end
end
