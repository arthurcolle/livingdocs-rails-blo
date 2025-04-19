require 'rails_helper'

RSpec.describe "api_usages/index", type: :view do
  before(:each) do
    assign(:api_usages, [
      ApiUsage.create!(
        user: nil,
        organization: nil,
        agent: nil,
        agent_task: nil,
        model: "Model",
        tokens_input: 2,
        tokens_output: 3,
        cost: "9.99",
        metadata: "MyText"
      ),
      ApiUsage.create!(
        user: nil,
        organization: nil,
        agent: nil,
        agent_task: nil,
        model: "Model",
        tokens_input: 2,
        tokens_output: 3,
        cost: "9.99",
        metadata: "MyText"
      )
    ])
  end

  it "renders a list of api_usages" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Model".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(3.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
  end
end
