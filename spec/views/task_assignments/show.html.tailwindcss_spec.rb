require 'rails_helper'

RSpec.describe "task_assignments/show", type: :view do
  before(:each) do
    assign(:task_assignment, TaskAssignment.create!(
      task: nil,
      user: nil
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
  end
end
