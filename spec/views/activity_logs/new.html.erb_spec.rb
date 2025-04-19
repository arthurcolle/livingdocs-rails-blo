require 'rails_helper'

RSpec.describe "activity_logs/new", type: :view do
  before(:each) do
    assign(:activity_log, ActivityLog.new(
      action: "MyString",
      actor_type: "MyString",
      actor_id: 1,
      target_type: "MyString",
      target_id: 1,
      metadata: "MyText",
      organization: nil,
      user: nil
    ))
  end

  it "renders new activity_log form" do
    render

    assert_select "form[action=?][method=?]", activity_logs_path, "post" do

      assert_select "input[name=?]", "activity_log[action]"

      assert_select "input[name=?]", "activity_log[actor_type]"

      assert_select "input[name=?]", "activity_log[actor_id]"

      assert_select "input[name=?]", "activity_log[target_type]"

      assert_select "input[name=?]", "activity_log[target_id]"

      assert_select "textarea[name=?]", "activity_log[metadata]"

      assert_select "input[name=?]", "activity_log[organization_id]"

      assert_select "input[name=?]", "activity_log[user_id]"
    end
  end
end
