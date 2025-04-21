require 'rails_helper'

RSpec.describe "user_settings/edit", type: :view do
  let(:user_setting) {
    UserSetting.create!(
      user: nil,
      key: "MyString",
      value: "MyString"
    )
  }

  before(:each) do
    assign(:user_setting, user_setting)
  end

  it "renders the edit user_setting form" do
    render

    assert_select "form[action=?][method=?]", user_setting_path(user_setting), "post" do

      assert_select "input[name=?]", "user_setting[user_id]"

      assert_select "input[name=?]", "user_setting[key]"

      assert_select "input[name=?]", "user_setting[value]"
    end
  end
end
