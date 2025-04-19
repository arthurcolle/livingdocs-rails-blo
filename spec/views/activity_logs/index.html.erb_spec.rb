require 'rails_helper'

RSpec.describe "activity_logs/index", type: :view do
  before(:each) do
    assign(:activity_logs, [
      ActivityLog.create!(
        action: "Action",
        actor_type: "Actor Type",
        actor_id: 2,
        target_type: "Target Type",
        target_id: 3,
        metadata: "MyText",
        organization: nil,
        user: nil
      ),
      ActivityLog.create!(
        action: "Action",
        actor_type: "Actor Type",
        actor_id: 2,
        target_type: "Target Type",
        target_id: 3,
        metadata: "MyText",
        organization: nil,
        user: nil
      )
    ])
  end

  it "renders a list of activity_logs" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Action".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Actor Type".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Target Type".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(3.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
  end
end
