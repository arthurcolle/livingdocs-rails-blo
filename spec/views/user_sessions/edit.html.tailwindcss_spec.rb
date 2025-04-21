require 'rails_helper'

RSpec.describe "user_sessions/edit", type: :view do
  let(:user_session) {
    UserSession.create!(
      user: nil,
      session_token: "MyString",
      device: "MyString"
    )
  }

  before(:each) do
    assign(:user_session, user_session)
  end

  it "renders the edit user_session form" do
    render

    assert_select "form[action=?][method=?]", user_session_path(user_session), "post" do

      assert_select "input[name=?]", "user_session[user_id]"

      assert_select "input[name=?]", "user_session[session_token]"

      assert_select "input[name=?]", "user_session[device]"
    end
  end
end
