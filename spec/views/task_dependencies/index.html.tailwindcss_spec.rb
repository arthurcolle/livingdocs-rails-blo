require 'rails_helper'

RSpec.describe "task_dependencies/index", type: :view do
  before(:each) do
    assign(:task_dependencies, [
      TaskDependency.create!(
        task: nil,
        depends_on_task: nil
      ),
      TaskDependency.create!(
        task: nil,
        depends_on_task: nil
      )
    ])
  end

  it "renders a list of task_dependencies" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
  end
end
