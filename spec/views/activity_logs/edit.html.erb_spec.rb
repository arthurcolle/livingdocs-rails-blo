require 'rails_helper'

RSpec.describe "activity_logs/edit", type: :view do
  let(:activity_log) {
    ActivityLog.create!(
      action: "MyString",
      actor_type: "MyString",
      actor_id: 1,
      target_type: "MyString",
      target_id: 1,
      metadata: "MyText",
      organization: nil,
      user: nil
    )
  }

  before(:each) do
    assign(:activity_log, activity_log)
  end

  it "renders the edit activity_log form" do
    render

    assert_select "form[action=?][method=?]", activity_log_path(activity_log), "post" do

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
