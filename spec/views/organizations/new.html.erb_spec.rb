require 'rails_helper'

RSpec.describe "organizations/new", type: :view do
  before(:each) do
    assign(:organization, Organization.new(
      name: "MyString",
      slug: "MyString",
      description: "MyText",
      logo: "MyString",
      settings: "MyText",
      status: "MyString"
    ))
  end

  it "renders new organization form" do
    render

    assert_select "form[action=?][method=?]", organizations_path, "post" do

      assert_select "input[name=?]", "organization[name]"

      assert_select "input[name=?]", "organization[slug]"

      assert_select "textarea[name=?]", "organization[description]"

      assert_select "input[name=?]", "organization[logo]"

      assert_select "textarea[name=?]", "organization[settings]"

      assert_select "input[name=?]", "organization[status]"
    end
  end
end
