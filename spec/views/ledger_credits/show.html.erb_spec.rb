require 'rails_helper'

RSpec.describe "ledger_credits/show", type: :view do
  before(:each) do
    assign(:ledger_credit, LedgerCredit.create!(
      amount: "9.99",
      ledger_account: nil,
      ledger_entry: nil,
      description: "Description"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(/Description/)
  end
end
