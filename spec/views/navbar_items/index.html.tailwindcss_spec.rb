require 'rails_helper'

RSpec.describe "navbar_items/index", type: :view do
  before(:each) do
    assign(:navbar_items, [
      NavbarItem.create!(
        name: "Name",
        url: "Url",
        position: 2,
        icon: "Icon",
        visible: false
      ),
      NavbarItem.create!(
        name: "Name",
        url: "Url",
        position: 2,
        icon: "Icon",
        visible: false
      )
    ])
  end

  it "renders a list of navbar_items" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Url".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Icon".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(false.to_s), count: 2
  end
end
