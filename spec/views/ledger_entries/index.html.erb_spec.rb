require 'rails_helper'

RSpec.describe "ledger_entries/index", type: :view do
  before(:each) do
    assign(:ledger_entries, [
      LedgerEntry.create!(
        entry_type: "Entry Type",
        amount: "9.99",
        ledger_account: nil,
        description: "Description",
        reference_type: "Reference Type",
        reference_id: 2,
        processed: false,
        status: "Status",
        metadata: "MyText"
      ),
      LedgerEntry.create!(
        entry_type: "Entry Type",
        amount: "9.99",
        ledger_account: nil,
        description: "Description",
        reference_type: "Reference Type",
        reference_id: 2,
        processed: false,
        status: "Status",
        metadata: "MyText"
      )
    ])
  end

  it "renders a list of ledger_entries" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Entry Type".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Description".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Reference Type".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(false.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Status".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
  end
end
