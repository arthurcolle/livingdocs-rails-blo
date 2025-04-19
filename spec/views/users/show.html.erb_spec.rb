require 'rails_helper'

RSpec.describe "users/show", type: :view do
  before(:each) do
    assign(:user, User.create!(
      username: "Username",
      email: "Email",
      stripe_token: "Stripe Token",
      google_token: "Google Token"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Username/)
    expect(rendered).to match(/Email/)
    expect(rendered).to match(/Stripe Token/)
    expect(rendered).to match(/Google Token/)
  end
end
