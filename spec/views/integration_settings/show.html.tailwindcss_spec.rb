require 'rails_helper'

RSpec.describe "integration_settings/show", type: :view do
  before(:each) do
    assign(:integration_setting, IntegrationSetting.create!(
      integration: nil,
      key: "Key",
      value: "Value"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/Key/)
    expect(rendered).to match(/Value/)
  end
end
