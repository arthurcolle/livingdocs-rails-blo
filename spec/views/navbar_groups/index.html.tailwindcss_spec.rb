require 'rails_helper'

RSpec.describe "navbar_groups/index", type: :view do
  before(:each) do
    assign(:navbar_groups, [
      NavbarGroup.create!(
        name: "Name",
        position: 2
      ),
      NavbarGroup.create!(
        name: "Name",
        position: 2
      )
    ])
  end

  it "renders a list of navbar_groups" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
  end
end
