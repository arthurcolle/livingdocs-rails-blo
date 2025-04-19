require 'rails_helper'

RSpec.describe "api_keys/edit", type: :view do
  let(:api_key) {
    ApiKey.create!(
      organization: nil,
      user: nil,
      name: "MyString",
      key: "MyString",
      scopes: "MyText",
      status: "MyString"
    )
  }

  before(:each) do
    assign(:api_key, api_key)
  end

  it "renders the edit api_key form" do
    render

    assert_select "form[action=?][method=?]", api_key_path(api_key), "post" do

      assert_select "input[name=?]", "api_key[organization_id]"

      assert_select "input[name=?]", "api_key[user_id]"

      assert_select "input[name=?]", "api_key[name]"

      assert_select "input[name=?]", "api_key[key]"

      assert_select "textarea[name=?]", "api_key[scopes]"

      assert_select "input[name=?]", "api_key[status]"
    end
  end
end
