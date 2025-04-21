require 'rails_helper'

RSpec.describe "audit_logs/new", type: :view do
  before(:each) do
    assign(:audit_log, AuditLog.new(
      user: nil,
      action: "MyString",
      auditable_type: "MyString",
      auditable_id: 1,
      details: "MyText"
    ))
  end

  it "renders new audit_log form" do
    render

    assert_select "form[action=?][method=?]", audit_logs_path, "post" do

      assert_select "input[name=?]", "audit_log[user_id]"

      assert_select "input[name=?]", "audit_log[action]"

      assert_select "input[name=?]", "audit_log[auditable_type]"

      assert_select "input[name=?]", "audit_log[auditable_id]"

      assert_select "textarea[name=?]", "audit_log[details]"
    end
  end
end
