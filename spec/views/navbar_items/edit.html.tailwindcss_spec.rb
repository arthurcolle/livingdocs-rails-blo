require 'rails_helper'

RSpec.describe "navbar_items/edit", type: :view do
  let(:navbar_item) {
    NavbarItem.create!(
      name: "MyString",
      url: "MyString",
      position: 1,
      icon: "MyString",
      visible: false
    )
  }

  before(:each) do
    assign(:navbar_item, navbar_item)
  end

  it "renders the edit navbar_item form" do
    render

    assert_select "form[action=?][method=?]", navbar_item_path(navbar_item), "post" do

      assert_select "input[name=?]", "navbar_item[name]"

      assert_select "input[name=?]", "navbar_item[url]"

      assert_select "input[name=?]", "navbar_item[position]"

      assert_select "input[name=?]", "navbar_item[icon]"

      assert_select "input[name=?]", "navbar_item[visible]"
    end
  end
end
