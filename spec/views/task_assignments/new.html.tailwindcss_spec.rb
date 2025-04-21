require 'rails_helper'

RSpec.describe "task_assignments/new", type: :view do
  before(:each) do
    assign(:task_assignment, TaskAssignment.new(
      task: nil,
      user: nil
    ))
  end

  it "renders new task_assignment form" do
    render

    assert_select "form[action=?][method=?]", task_assignments_path, "post" do

      assert_select "input[name=?]", "task_assignment[task_id]"

      assert_select "input[name=?]", "task_assignment[user_id]"
    end
  end
end
