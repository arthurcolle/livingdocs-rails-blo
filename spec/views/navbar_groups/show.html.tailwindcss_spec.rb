require 'rails_helper'

RSpec.describe "navbar_groups/show", type: :view do
  before(:each) do
    assign(:navbar_group, NavbarGroup.create!(
      name: "Name",
      position: 2
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/2/)
  end
end
