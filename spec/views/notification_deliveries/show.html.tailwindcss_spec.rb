require 'rails_helper'

RSpec.describe "notification_deliveries/show", type: :view do
  before(:each) do
    assign(:notification_delivery, NotificationDelivery.create!(
      notification: nil,
      channel: "Channel",
      status: "Status"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/Channel/)
    expect(rendered).to match(/Status/)
  end
end
