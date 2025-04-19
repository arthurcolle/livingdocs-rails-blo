require 'rails_helper'

RSpec.describe "prompts/new", type: :view do
  before(:each) do
    assign(:prompt, Prompt.new(
      title: "MyString",
      body: "MyText",
      user: nil
    ))
  end

  it "renders new prompt form" do
    render

    assert_select "form[action=?][method=?]", prompts_path, "post" do

      assert_select "input[name=?]", "prompt[title]"

      assert_select "textarea[name=?]", "prompt[body]"

      assert_select "input[name=?]", "prompt[user_id]"
    end
  end
end
