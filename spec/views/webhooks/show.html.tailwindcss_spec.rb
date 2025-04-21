require 'rails_helper'

RSpec.describe "webhooks/show", type: :view do
  before(:each) do
    assign(:webhook, Webhook.create!(
      url: "Url",
      event: "Event",
      active: false,
      secret: "Secret"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Url/)
    expect(rendered).to match(/Event/)
    expect(rendered).to match(/false/)
    expect(rendered).to match(/Secret/)
  end
end
