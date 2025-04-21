require 'rails_helper'

RSpec.describe "navbar_items/show", type: :view do
  before(:each) do
    assign(:navbar_item, NavbarItem.create!(
      name: "Name",
      url: "Url",
      position: 2,
      icon: "Icon",
      visible: false
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Url/)
    expect(rendered).to match(/2/)
    expect(rendered).to match(/Icon/)
    expect(rendered).to match(/false/)
  end
end
