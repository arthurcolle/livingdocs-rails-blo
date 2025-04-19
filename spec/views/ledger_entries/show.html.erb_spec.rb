require 'rails_helper'

RSpec.describe "ledger_entries/show", type: :view do
  before(:each) do
    assign(:ledger_entry, LedgerEntry.create!(
      entry_type: "Entry Type",
      amount: "9.99",
      ledger_account: nil,
      description: "Description",
      reference_type: "Reference Type",
      reference_id: 2,
      processed: false,
      status: "Status",
      metadata: "MyText"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Entry Type/)
    expect(rendered).to match(/9.99/)
    expect(rendered).to match(//)
    expect(rendered).to match(/Description/)
    expect(rendered).to match(/Reference Type/)
    expect(rendered).to match(/2/)
    expect(rendered).to match(/false/)
    expect(rendered).to match(/Status/)
    expect(rendered).to match(/MyText/)
  end
end
