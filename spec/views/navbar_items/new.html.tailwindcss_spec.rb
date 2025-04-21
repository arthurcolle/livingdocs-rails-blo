require 'rails_helper'

RSpec.describe "navbar_items/new", type: :view do
  before(:each) do
    assign(:navbar_item, NavbarItem.new(
      name: "MyString",
      url: "MyString",
      position: 1,
      icon: "MyString",
      visible: false
    ))
  end

  it "renders new navbar_item form" do
    render

    assert_select "form[action=?][method=?]", navbar_items_path, "post" do

      assert_select "input[name=?]", "navbar_item[name]"

      assert_select "input[name=?]", "navbar_item[url]"

      assert_select "input[name=?]", "navbar_item[position]"

      assert_select "input[name=?]", "navbar_item[icon]"

      assert_select "input[name=?]", "navbar_item[visible]"
    end
  end
end
