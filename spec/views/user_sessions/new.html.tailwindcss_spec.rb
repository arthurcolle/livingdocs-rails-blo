require 'rails_helper'

RSpec.describe "user_sessions/new", type: :view do
  before(:each) do
    assign(:user_session, UserSession.new(
      user: nil,
      session_token: "MyString",
      device: "MyString"
    ))
  end

  it "renders new user_session form" do
    render

    assert_select "form[action=?][method=?]", user_sessions_path, "post" do

      assert_select "input[name=?]", "user_session[user_id]"

      assert_select "input[name=?]", "user_session[session_token]"

      assert_select "input[name=?]", "user_session[device]"
    end
  end
end
