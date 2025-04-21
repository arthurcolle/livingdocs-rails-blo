require 'rails_helper'

RSpec.describe "task_recurrences/new", type: :view do
  before(:each) do
    assign(:task_recurrence, TaskRecurrence.new(
      task: nil,
      rule: "MyString"
    ))
  end

  it "renders new task_recurrence form" do
    render

    assert_select "form[action=?][method=?]", task_recurrences_path, "post" do

      assert_select "input[name=?]", "task_recurrence[task_id]"

      assert_select "input[name=?]", "task_recurrence[rule]"
    end
  end
end
