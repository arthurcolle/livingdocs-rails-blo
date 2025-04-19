require 'rails_helper'

RSpec.describe "activity_logs/show", type: :view do
  before(:each) do
    assign(:activity_log, ActivityLog.create!(
      action: "Action",
      actor_type: "Actor Type",
      actor_id: 2,
      target_type: "Target Type",
      target_id: 3,
      metadata: "MyText",
      organization: nil,
      user: nil
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Action/)
    expect(rendered).to match(/Actor Type/)
    expect(rendered).to match(/2/)
    expect(rendered).to match(/Target Type/)
    expect(rendered).to match(/3/)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
  end
end
