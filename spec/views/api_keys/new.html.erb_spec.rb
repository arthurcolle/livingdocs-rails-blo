require 'rails_helper'

RSpec.describe "api_keys/new", type: :view do
  before(:each) do
    assign(:api_key, ApiKey.new(
      organization: nil,
      user: nil,
      name: "MyString",
      key: "MyString",
      scopes: "MyText",
      status: "MyString"
    ))
  end

  it "renders new api_key form" do
    render

    assert_select "form[action=?][method=?]", api_keys_path, "post" do

      assert_select "input[name=?]", "api_key[organization_id]"

      assert_select "input[name=?]", "api_key[user_id]"

      assert_select "input[name=?]", "api_key[name]"

      assert_select "input[name=?]", "api_key[key]"

      assert_select "textarea[name=?]", "api_key[scopes]"

      assert_select "input[name=?]", "api_key[status]"
    end
  end
end
