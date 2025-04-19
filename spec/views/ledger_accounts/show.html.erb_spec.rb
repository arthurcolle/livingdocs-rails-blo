require 'rails_helper'

RSpec.describe "ledger_accounts/show", type: :view do
  before(:each) do
    assign(:ledger_account, LedgerAccount.create!(
      name: "Name",
      account_type: "Account Type",
      user: nil,
      organization: nil,
      balance: "9.99",
      status: "Status",
      metadata: "MyText"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Account Type/)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(/Status/)
    expect(rendered).to match(/MyText/)
  end
end
