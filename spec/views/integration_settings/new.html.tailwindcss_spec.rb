require 'rails_helper'

RSpec.describe "integration_settings/new", type: :view do
  before(:each) do
    assign(:integration_setting, IntegrationSetting.new(
      integration: nil,
      key: "MyString",
      value: "MyString"
    ))
  end

  it "renders new integration_setting form" do
    render

    assert_select "form[action=?][method=?]", integration_settings_path, "post" do

      assert_select "input[name=?]", "integration_setting[integration_id]"

      assert_select "input[name=?]", "integration_setting[key]"

      assert_select "input[name=?]", "integration_setting[value]"
    end
  end
end
