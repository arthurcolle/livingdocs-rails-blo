require 'rails_helper'

RSpec.describe "webhooks/index", type: :view do
  before(:each) do
    assign(:webhooks, [
      Webhook.create!(
        url: "Url",
        event: "Event",
        active: false,
        secret: "Secret"
      ),
      Webhook.create!(
        url: "Url",
        event: "Event",
        active: false,
        secret: "Secret"
      )
    ])
  end

  it "renders a list of webhooks" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Url".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Event".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(false.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Secret".to_s), count: 2
  end
end
