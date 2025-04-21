require 'rails_helper'

RSpec.describe "webhooks/edit", type: :view do
  let(:webhook) {
    Webhook.create!(
      url: "MyString",
      event: "MyString",
      active: false,
      secret: "MyString"
    )
  }

  before(:each) do
    assign(:webhook, webhook)
  end

  it "renders the edit webhook form" do
    render

    assert_select "form[action=?][method=?]", webhook_path(webhook), "post" do

      assert_select "input[name=?]", "webhook[url]"

      assert_select "input[name=?]", "webhook[event]"

      assert_select "input[name=?]", "webhook[active]"

      assert_select "input[name=?]", "webhook[secret]"
    end
  end
end
