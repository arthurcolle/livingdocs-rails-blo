require 'rails_helper'

RSpec.describe "integration_settings/edit", type: :view do
  let(:integration_setting) {
    IntegrationSetting.create!(
      integration: nil,
      key: "MyString",
      value: "MyString"
    )
  }

  before(:each) do
    assign(:integration_setting, integration_setting)
  end

  it "renders the edit integration_setting form" do
    render

    assert_select "form[action=?][method=?]", integration_setting_path(integration_setting), "post" do

      assert_select "input[name=?]", "integration_setting[integration_id]"

      assert_select "input[name=?]", "integration_setting[key]"

      assert_select "input[name=?]", "integration_setting[value]"
    end
  end
end
