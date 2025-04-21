require 'rails_helper'

RSpec.describe "webhook_events/show", type: :view do
  before(:each) do
    assign(:webhook_event, WebhookEvent.create!(
      webhook: nil,
      payload: "MyText",
      status: "Status"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/MyText/)
    expect(rendered).to match(/Status/)
  end
end
