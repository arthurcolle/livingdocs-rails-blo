require 'rails_helper'

RSpec.describe "api_keys/show", type: :view do
  before(:each) do
    assign(:api_key, ApiKey.create!(
      organization: nil,
      user: nil,
      name: "Name",
      key: "Key",
      scopes: "MyText",
      status: "Status"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Key/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/Status/)
  end
end
