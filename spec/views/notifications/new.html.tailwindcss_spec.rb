require 'rails_helper'

RSpec.describe "notifications/new", type: :view do
  before(:each) do
    assign(:notification, Notification.new(
      user: nil,
      message: "MyText",
      notification_type: "MyString"
    ))
  end

  it "renders new notification form" do
    render

    assert_select "form[action=?][method=?]", notifications_path, "post" do

      assert_select "input[name=?]", "notification[user_id]"

      assert_select "textarea[name=?]", "notification[message]"

      assert_select "input[name=?]", "notification[notification_type]"
    end
  end
end
