require 'rails_helper'

RSpec.describe "feature_flags/show", type: :view do
  before(:each) do
    assign(:feature_flag, FeatureFlag.create!(
      name: "Name",
      enabled: false,
      description: "MyText"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/false/)
    expect(rendered).to match(/MyText/)
  end
end
