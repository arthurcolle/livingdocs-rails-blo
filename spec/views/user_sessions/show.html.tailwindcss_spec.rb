require 'rails_helper'

RSpec.describe "user_sessions/show", type: :view do
  before(:each) do
    assign(:user_session, UserSession.create!(
      user: nil,
      session_token: "Session Token",
      device: "Device"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/Session Token/)
    expect(rendered).to match(/Device/)
  end
end
