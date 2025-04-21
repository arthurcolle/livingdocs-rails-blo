require 'rails_helper'

RSpec.describe "integrations/show", type: :view do
  before(:each) do
    assign(:integration, Integration.create!(
      name: "Name",
      provider: "Provider",
      active: false,
      settings: "MyText"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Provider/)
    expect(rendered).to match(/false/)
    expect(rendered).to match(/MyText/)
  end
end
