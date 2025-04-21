require 'rails_helper'

RSpec.describe "notification_deliveries/index", type: :view do
  before(:each) do
    assign(:notification_deliveries, [
      NotificationDelivery.create!(
        notification: nil,
        channel: "Channel",
        status: "Status"
      ),
      NotificationDelivery.create!(
        notification: nil,
        channel: "Channel",
        status: "Status"
      )
    ])
  end

  it "renders a list of notification_deliveries" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Channel".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Status".to_s), count: 2
  end
end
