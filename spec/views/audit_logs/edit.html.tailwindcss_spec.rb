require 'rails_helper'

RSpec.describe "audit_logs/edit", type: :view do
  let(:audit_log) {
    AuditLog.create!(
      user: nil,
      action: "MyString",
      auditable_type: "MyString",
      auditable_id: 1,
      details: "MyText"
    )
  }

  before(:each) do
    assign(:audit_log, audit_log)
  end

  it "renders the edit audit_log form" do
    render

    assert_select "form[action=?][method=?]", audit_log_path(audit_log), "post" do

      assert_select "input[name=?]", "audit_log[user_id]"

      assert_select "input[name=?]", "audit_log[action]"

      assert_select "input[name=?]", "audit_log[auditable_type]"

      assert_select "input[name=?]", "audit_log[auditable_id]"

      assert_select "textarea[name=?]", "audit_log[details]"
    end
  end
end
