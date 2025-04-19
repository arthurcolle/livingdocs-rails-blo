require 'rails_helper'

RSpec.describe "api_usages/edit", type: :view do
  let(:api_usage) {
    ApiUsage.create!(
      user: nil,
      organization: nil,
      agent: nil,
      agent_task: nil,
      model: "MyString",
      tokens_input: 1,
      tokens_output: 1,
      cost: "9.99",
      metadata: "MyText"
    )
  }

  before(:each) do
    assign(:api_usage, api_usage)
  end

  it "renders the edit api_usage form" do
    render

    assert_select "form[action=?][method=?]", api_usage_path(api_usage), "post" do

      assert_select "input[name=?]", "api_usage[user_id]"

      assert_select "input[name=?]", "api_usage[organization_id]"

      assert_select "input[name=?]", "api_usage[agent_id]"

      assert_select "input[name=?]", "api_usage[agent_task_id]"

      assert_select "input[name=?]", "api_usage[model]"

      assert_select "input[name=?]", "api_usage[tokens_input]"

      assert_select "input[name=?]", "api_usage[tokens_output]"

      assert_select "input[name=?]", "api_usage[cost]"

      assert_select "textarea[name=?]", "api_usage[metadata]"
    end
  end
end
