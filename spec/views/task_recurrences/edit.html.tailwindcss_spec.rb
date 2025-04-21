require 'rails_helper'

RSpec.describe "task_recurrences/edit", type: :view do
  let(:task_recurrence) {
    TaskRecurrence.create!(
      task: nil,
      rule: "MyString"
    )
  }

  before(:each) do
    assign(:task_recurrence, task_recurrence)
  end

  it "renders the edit task_recurrence form" do
    render

    assert_select "form[action=?][method=?]", task_recurrence_path(task_recurrence), "post" do

      assert_select "input[name=?]", "task_recurrence[task_id]"

      assert_select "input[name=?]", "task_recurrence[rule]"
    end
  end
end
