require 'rails_helper'

RSpec.describe "notification_preferences/index", type: :view do
  before(:each) do
    assign(:notification_preferences, [
      NotificationPreference.create!(
        user: nil,
        notification_type: "Notification Type",
        enabled: false,
        channel: "Channel"
      ),
      NotificationPreference.create!(
        user: nil,
        notification_type: "Notification Type",
        enabled: false,
        channel: "Channel"
      )
    ])
  end

  it "renders a list of notification_preferences" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Notification Type".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(false.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Channel".to_s), count: 2
  end
end
