require 'rails_helper'

RSpec.describe "task_recurrences/index", type: :view do
  before(:each) do
    assign(:task_recurrences, [
      TaskRecurrence.create!(
        task: nil,
        rule: "Rule"
      ),
      TaskRecurrence.create!(
        task: nil,
        rule: "Rule"
      )
    ])
  end

  it "renders a list of task_recurrences" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Rule".to_s), count: 2
  end
end
