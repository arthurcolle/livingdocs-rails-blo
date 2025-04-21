require 'rails_helper'

RSpec.describe "task_dependencies/new", type: :view do
  before(:each) do
    assign(:task_dependency, TaskDependency.new(
      task: nil,
      depends_on_task: nil
    ))
  end

  it "renders new task_dependency form" do
    render

    assert_select "form[action=?][method=?]", task_dependencies_path, "post" do

      assert_select "input[name=?]", "task_dependency[task_id]"

      assert_select "input[name=?]", "task_dependency[depends_on_task_id]"
    end
  end
end
