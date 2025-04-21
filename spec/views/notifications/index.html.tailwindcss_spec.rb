require 'rails_helper'

RSpec.describe "notifications/index", type: :view do
  before(:each) do
    assign(:notifications, [
      Notification.create!(
        user: nil,
        message: "MyText",
        notification_type: "Notification Type"
      ),
      Notification.create!(
        user: nil,
        message: "MyText",
        notification_type: "Notification Type"
      )
    ])
  end

  it "renders a list of notifications" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Notification Type".to_s), count: 2
  end
end
