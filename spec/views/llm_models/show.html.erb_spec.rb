require 'rails_helper'

RSpec.describe "llm_models/show", type: :view do
  before(:each) do
    assign(:llm_model, LlmModel.create!(
      name: "Name",
      slug: "Slug",
      organization: nil,
      model_type: "Model Type",
      context_window: 2,
      max_tokens_input: 3,
      max_tokens_output: 4,
      input_price_per_token: "9.99",
      output_price_per_token: "9.99",
      capabilities: "MyText",
      settings: "MyText",
      status: "Status"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Slug/)
    expect(rendered).to match(//)
    expect(rendered).to match(/Model Type/)
    expect(rendered).to match(/2/)
    expect(rendered).to match(/3/)
    expect(rendered).to match(/4/)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/Status/)
  end
end
