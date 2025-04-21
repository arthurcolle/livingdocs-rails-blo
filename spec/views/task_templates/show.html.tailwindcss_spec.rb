require 'rails_helper'

RSpec.describe "task_templates/show", type: :view do
  before(:each) do
    assign(:task_template, TaskTemplate.create!(
      name: "Name",
      description: "MyText",
      template: "MyText"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/MyText/)
  end
end
