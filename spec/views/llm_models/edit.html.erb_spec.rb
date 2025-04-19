require 'rails_helper'

RSpec.describe "llm_models/edit", type: :view do
  let(:llm_model) {
    LlmModel.create!(
      name: "MyString",
      slug: "MyString",
      organization: nil,
      model_type: "MyString",
      context_window: 1,
      max_tokens_input: 1,
      max_tokens_output: 1,
      input_price_per_token: "9.99",
      output_price_per_token: "9.99",
      capabilities: "MyText",
      settings: "MyText",
      status: "MyString"
    )
  }

  before(:each) do
    assign(:llm_model, llm_model)
  end

  it "renders the edit llm_model form" do
    render

    assert_select "form[action=?][method=?]", llm_model_path(llm_model), "post" do

      assert_select "input[name=?]", "llm_model[name]"

      assert_select "input[name=?]", "llm_model[slug]"

      assert_select "input[name=?]", "llm_model[organization_id]"

      assert_select "input[name=?]", "llm_model[model_type]"

      assert_select "input[name=?]", "llm_model[context_window]"

      assert_select "input[name=?]", "llm_model[max_tokens_input]"

      assert_select "input[name=?]", "llm_model[max_tokens_output]"

      assert_select "input[name=?]", "llm_model[input_price_per_token]"

      assert_select "input[name=?]", "llm_model[output_price_per_token]"

      assert_select "textarea[name=?]", "llm_model[capabilities]"

      assert_select "textarea[name=?]", "llm_model[settings]"

      assert_select "input[name=?]", "llm_model[status]"
    end
  end
end
