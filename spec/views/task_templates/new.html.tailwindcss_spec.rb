require 'rails_helper'

RSpec.describe "task_templates/new", type: :view do
  before(:each) do
    assign(:task_template, TaskTemplate.new(
      name: "MyString",
      description: "MyText",
      template: "MyText"
    ))
  end

  it "renders new task_template form" do
    render

    assert_select "form[action=?][method=?]", task_templates_path, "post" do

      assert_select "input[name=?]", "task_template[name]"

      assert_select "textarea[name=?]", "task_template[description]"

      assert_select "textarea[name=?]", "task_template[template]"
    end
  end
end
