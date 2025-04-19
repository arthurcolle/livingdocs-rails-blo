require 'rails_helper'

RSpec.describe "prompts/edit", type: :view do
  let(:prompt) {
    Prompt.create!(
      title: "MyString",
      body: "MyText",
      user: nil
    )
  }

  before(:each) do
    assign(:prompt, prompt)
  end

  it "renders the edit prompt form" do
    render

    assert_select "form[action=?][method=?]", prompt_path(prompt), "post" do

      assert_select "input[name=?]", "prompt[title]"

      assert_select "textarea[name=?]", "prompt[body]"

      assert_select "input[name=?]", "prompt[user_id]"
    end
  end
end
