require 'rails_helper'

RSpec.describe "task_recurrences/show", type: :view do
  before(:each) do
    assign(:task_recurrence, TaskRecurrence.create!(
      task: nil,
      rule: "Rule"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/Rule/)
  end
end
