require 'rails_helper'

RSpec.describe "notifications/edit", type: :view do
  let(:notification) {
    Notification.create!(
      user: nil,
      message: "MyText",
      notification_type: "MyString"
    )
  }

  before(:each) do
    assign(:notification, notification)
  end

  it "renders the edit notification form" do
    render

    assert_select "form[action=?][method=?]", notification_path(notification), "post" do

      assert_select "input[name=?]", "notification[user_id]"

      assert_select "textarea[name=?]", "notification[message]"

      assert_select "input[name=?]", "notification[notification_type]"
    end
  end
end
