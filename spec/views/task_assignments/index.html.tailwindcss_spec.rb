require 'rails_helper'

RSpec.describe "task_assignments/index", type: :view do
  before(:each) do
    assign(:task_assignments, [
      TaskAssignment.create!(
        task: nil,
        user: nil
      ),
      TaskAssignment.create!(
        task: nil,
        user: nil
      )
    ])
  end

  it "renders a list of task_assignments" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
  end
end
