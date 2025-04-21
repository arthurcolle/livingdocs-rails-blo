require 'rails_helper'

RSpec.describe "task_dependencies/edit", type: :view do
  let(:task_dependency) {
    TaskDependency.create!(
      task: nil,
      depends_on_task: nil
    )
  }

  before(:each) do
    assign(:task_dependency, task_dependency)
  end

  it "renders the edit task_dependency form" do
    render

    assert_select "form[action=?][method=?]", task_dependency_path(task_dependency), "post" do

      assert_select "input[name=?]", "task_dependency[task_id]"

      assert_select "input[name=?]", "task_dependency[depends_on_task_id]"
    end
  end
end
