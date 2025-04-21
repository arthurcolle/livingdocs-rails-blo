require 'rails_helper'

RSpec.describe "audit_logs/index", type: :view do
  before(:each) do
    assign(:audit_logs, [
      AuditLog.create!(
        user: nil,
        action: "Action",
        auditable_type: "Auditable Type",
        auditable_id: 2,
        details: "MyText"
      ),
      AuditLog.create!(
        user: nil,
        action: "Action",
        auditable_type: "Auditable Type",
        auditable_id: 2,
        details: "MyText"
      )
    ])
  end

  it "renders a list of audit_logs" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Action".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Auditable Type".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
  end
end
