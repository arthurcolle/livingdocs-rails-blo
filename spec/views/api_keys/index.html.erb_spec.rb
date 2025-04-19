require 'rails_helper'

RSpec.describe "api_keys/index", type: :view do
  before(:each) do
    assign(:api_keys, [
      ApiKey.create!(
        organization: nil,
        user: nil,
        name: "Name",
        key: "Key",
        scopes: "MyText",
        status: "Status"
      ),
      ApiKey.create!(
        organization: nil,
        user: nil,
        name: "Name",
        key: "Key",
        scopes: "MyText",
        status: "Status"
      )
    ])
  end

  it "renders a list of api_keys" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Key".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Status".to_s), count: 2
  end
end
