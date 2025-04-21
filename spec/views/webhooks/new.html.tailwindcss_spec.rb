require 'rails_helper'

RSpec.describe "webhooks/new", type: :view do
  before(:each) do
    assign(:webhook, Webhook.new(
      url: "MyString",
      event: "MyString",
      active: false,
      secret: "MyString"
    ))
  end

  it "renders new webhook form" do
    render

    assert_select "form[action=?][method=?]", webhooks_path, "post" do

      assert_select "input[name=?]", "webhook[url]"

      assert_select "input[name=?]", "webhook[event]"

      assert_select "input[name=?]", "webhook[active]"

      assert_select "input[name=?]", "webhook[secret]"
    end
  end
end
