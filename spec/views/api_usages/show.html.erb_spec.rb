require 'rails_helper'

RSpec.describe "api_usages/show", type: :view do
  before(:each) do
    assign(:api_usage, ApiUsage.create!(
      user: nil,
      organization: nil,
      agent: nil,
      agent_task: nil,
      model: "Model",
      tokens_input: 2,
      tokens_output: 3,
      cost: "9.99",
      metadata: "MyText"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(/Model/)
    expect(rendered).to match(/2/)
    expect(rendered).to match(/3/)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(/MyText/)
  end
end
