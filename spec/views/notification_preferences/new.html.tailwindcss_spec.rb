require 'rails_helper'

RSpec.describe "notification_preferences/new", type: :view do
  before(:each) do
    assign(:notification_preference, NotificationPreference.new(
      user: nil,
      notification_type: "MyString",
      enabled: false,
      channel: "MyString"
    ))
  end

  it "renders new notification_preference form" do
    render

    assert_select "form[action=?][method=?]", notification_preferences_path, "post" do

      assert_select "input[name=?]", "notification_preference[user_id]"

      assert_select "input[name=?]", "notification_preference[notification_type]"

      assert_select "input[name=?]", "notification_preference[enabled]"

      assert_select "input[name=?]", "notification_preference[channel]"
    end
  end
end
