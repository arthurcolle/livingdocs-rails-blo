require 'rails_helper'

RSpec.describe "notification_deliveries/edit", type: :view do
  let(:notification_delivery) {
    NotificationDelivery.create!(
      notification: nil,
      channel: "MyString",
      status: "MyString"
    )
  }

  before(:each) do
    assign(:notification_delivery, notification_delivery)
  end

  it "renders the edit notification_delivery form" do
    render

    assert_select "form[action=?][method=?]", notification_delivery_path(notification_delivery), "post" do

      assert_select "input[name=?]", "notification_delivery[notification_id]"

      assert_select "input[name=?]", "notification_delivery[channel]"

      assert_select "input[name=?]", "notification_delivery[status]"
    end
  end
end
