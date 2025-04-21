require 'rails_helper'

RSpec.describe "notification_preferences/show", type: :view do
  before(:each) do
    assign(:notification_preference, NotificationPreference.create!(
      user: nil,
      notification_type: "Notification Type",
      enabled: false,
      channel: "Channel"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/Notification Type/)
    expect(rendered).to match(/false/)
    expect(rendered).to match(/Channel/)
  end
end
