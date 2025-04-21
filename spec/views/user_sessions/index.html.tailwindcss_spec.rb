require 'rails_helper'

RSpec.describe "user_sessions/index", type: :view do
  before(:each) do
    assign(:user_sessions, [
      UserSession.create!(
        user: nil,
        session_token: "Session Token",
        device: "Device"
      ),
      UserSession.create!(
        user: nil,
        session_token: "Session Token",
        device: "Device"
      )
    ])
  end

  it "renders a list of user_sessions" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Session Token".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Device".to_s), count: 2
  end
end
