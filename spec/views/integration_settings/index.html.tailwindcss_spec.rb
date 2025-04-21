require 'rails_helper'

RSpec.describe "integration_settings/index", type: :view do
  before(:each) do
    assign(:integration_settings, [
      IntegrationSetting.create!(
        integration: nil,
        key: "Key",
        value: "Value"
      ),
      IntegrationSetting.create!(
        integration: nil,
        key: "Key",
        value: "Value"
      )
    ])
  end

  it "renders a list of integration_settings" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Key".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Value".to_s), count: 2
  end
end
