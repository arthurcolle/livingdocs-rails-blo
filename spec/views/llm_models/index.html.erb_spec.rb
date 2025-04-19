require 'rails_helper'

RSpec.describe "llm_models/index", type: :view do
  before(:each) do
    assign(:llm_models, [
      LlmModel.create!(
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
      ),
      LlmModel.create!(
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
      )
    ])
  end

  it "renders a list of llm_models" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Slug".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Model Type".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(3.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(4.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Status".to_s), count: 2
  end
end
