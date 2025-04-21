require 'rails_helper'

RSpec.describe "task_templates/index", type: :view do
  before(:each) do
    assign(:task_templates, [
      TaskTemplate.create!(
        name: "Name",
        description: "MyText",
        template: "MyText"
      ),
      TaskTemplate.create!(
        name: "Name",
        description: "MyText",
        template: "MyText"
      )
    ])
  end

  it "renders a list of task_templates" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
  end
end
