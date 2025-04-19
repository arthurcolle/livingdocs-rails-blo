require 'rails_helper'

RSpec.describe "users/index", type: :view do
  before(:each) do
    assign(:users, [
      User.create!(
        username: "Username",
        email: "Email",
        stripe_token: "Stripe Token",
        google_token: "Google Token"
      ),
      User.create!(
        username: "Username",
        email: "Email",
        stripe_token: "Stripe Token",
        google_token: "Google Token"
      )
    ])
  end

  it "renders a list of users" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Username".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Email".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Stripe Token".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Google Token".to_s), count: 2
  end
end
