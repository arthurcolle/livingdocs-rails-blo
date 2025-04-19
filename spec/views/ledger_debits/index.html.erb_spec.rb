require 'rails_helper'

RSpec.describe "ledger_debits/index", type: :view do
  before(:each) do
    assign(:ledger_debits, [
      LedgerDebit.create!(
        amount: "9.99",
        ledger_account: nil,
        ledger_entry: nil,
        description: "Description"
      ),
      LedgerDebit.create!(
        amount: "9.99",
        ledger_account: nil,
        ledger_entry: nil,
        description: "Description"
      )
    ])
  end

  it "renders a list of ledger_debits" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Description".to_s), count: 2
  end
end
