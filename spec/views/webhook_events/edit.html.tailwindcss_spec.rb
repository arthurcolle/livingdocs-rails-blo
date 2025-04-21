require 'rails_helper'

RSpec.describe "webhook_events/edit", type: :view do
  let(:webhook_event) {
    WebhookEvent.create!(
      webhook: nil,
      payload: "MyText",
      status: "MyString"
    )
  }

  before(:each) do
    assign(:webhook_event, webhook_event)
  end

  it "renders the edit webhook_event form" do
    render

    assert_select "form[action=?][method=?]", webhook_event_path(webhook_event), "post" do

      assert_select "input[name=?]", "webhook_event[webhook_id]"

      assert_select "textarea[name=?]", "webhook_event[payload]"

      assert_select "input[name=?]", "webhook_event[status]"
    end
  end
end
