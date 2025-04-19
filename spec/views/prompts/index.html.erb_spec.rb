require 'rails_helper'

RSpec.describe "prompts/index", type: :view do
  before(:each) do
    assign(:prompts, [
      Prompt.create!(
        title: "Title",
        body: "MyText",
        user: nil
      ),
      Prompt.create!(
        title: "Title",
        body: "MyText",
        user: nil
      )
    ])
  end

  it "renders a list of prompts" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Title".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
  end
end
