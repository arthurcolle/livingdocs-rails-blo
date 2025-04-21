require 'rails_helper'

RSpec.describe "notification_deliveries/new", type: :view do
  before(:each) do
    assign(:notification_delivery, NotificationDelivery.new(
      notification: nil,
      channel: "MyString",
      status: "MyString"
    ))
  end

  it "renders new notification_delivery form" do
    render

    assert_select "form[action=?][method=?]", notification_deliveries_path, "post" do

      assert_select "input[name=?]", "notification_delivery[notification_id]"

      assert_select "input[name=?]", "notification_delivery[channel]"

      assert_select "input[name=?]", "notification_delivery[status]"
    end
  end
end
