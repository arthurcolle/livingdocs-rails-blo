require 'rails_helper'

RSpec.describe "notification_preferences/edit", type: :view do
  let(:notification_preference) {
    NotificationPreference.create!(
      user: nil,
      notification_type: "MyString",
      enabled: false,
      channel: "MyString"
    )
  }

  before(:each) do
    assign(:notification_preference, notification_preference)
  end

  it "renders the edit notification_preference form" do
    render

    assert_select "form[action=?][method=?]", notification_preference_path(notification_preference), "post" do

      assert_select "input[name=?]", "notification_preference[user_id]"

      assert_select "input[name=?]", "notification_preference[notification_type]"

      assert_select "input[name=?]", "notification_preference[enabled]"

      assert_select "input[name=?]", "notification_preference[channel]"
    end
  end
end
