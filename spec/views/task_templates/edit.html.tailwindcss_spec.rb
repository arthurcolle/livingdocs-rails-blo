require 'rails_helper'

RSpec.describe "task_templates/edit", type: :view do
  let(:task_template) {
    TaskTemplate.create!(
      name: "MyString",
      description: "MyText",
      template: "MyText"
    )
  }

  before(:each) do
    assign(:task_template, task_template)
  end

  it "renders the edit task_template form" do
    render

    assert_select "form[action=?][method=?]", task_template_path(task_template), "post" do

      assert_select "input[name=?]", "task_template[name]"

      assert_select "textarea[name=?]", "task_template[description]"

      assert_select "textarea[name=?]", "task_template[template]"
    end
  end
end
