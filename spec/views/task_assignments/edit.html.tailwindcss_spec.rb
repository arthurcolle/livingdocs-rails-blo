require 'rails_helper'

RSpec.describe "task_assignments/edit", type: :view do
  let(:task_assignment) {
    TaskAssignment.create!(
      task: nil,
      user: nil
    )
  }

  before(:each) do
    assign(:task_assignment, task_assignment)
  end

  it "renders the edit task_assignment form" do
    render

    assert_select "form[action=?][method=?]", task_assignment_path(task_assignment), "post" do

      assert_select "input[name=?]", "task_assignment[task_id]"

      assert_select "input[name=?]", "task_assignment[user_id]"
    end
  end
end
