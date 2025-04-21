require 'rails_helper'

RSpec.describe "task_dependencies/show", type: :view do
  before(:each) do
    assign(:task_dependency, TaskDependency.create!(
      task: nil,
      depends_on_task: nil
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
  end
end
