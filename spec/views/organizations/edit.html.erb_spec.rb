require 'rails_helper'

RSpec.describe "organizations/edit", type: :view do
  let(:organization) {
    Organization.create!(
      name: "MyString",
      slug: "MyString",
      description: "MyText",
      logo: "MyString",
      settings: "MyText",
      status: "MyString"
    )
  }

  before(:each) do
    assign(:organization, organization)
  end

  it "renders the edit organization form" do
    render

    assert_select "form[action=?][method=?]", organization_path(organization), "post" do

      assert_select "input[name=?]", "organization[name]"

      assert_select "input[name=?]", "organization[slug]"

      assert_select "textarea[name=?]", "organization[description]"

      assert_select "input[name=?]", "organization[logo]"

      assert_select "textarea[name=?]", "organization[settings]"

      assert_select "input[name=?]", "organization[status]"
    end
  end
end
