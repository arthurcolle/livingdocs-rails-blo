require 'rails_helper'

RSpec.describe "audit_logs/show", type: :view do
  before(:each) do
    assign(:audit_log, AuditLog.create!(
      user: nil,
      action: "Action",
      auditable_type: "Auditable Type",
      auditable_id: 2,
      details: "MyText"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/Action/)
    expect(rendered).to match(/Auditable Type/)
    expect(rendered).to match(/2/)
    expect(rendered).to match(/MyText/)
  end
end
