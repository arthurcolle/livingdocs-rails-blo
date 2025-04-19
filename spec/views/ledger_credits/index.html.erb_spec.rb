require 'rails_helper'

RSpec.describe "ledger_credits/index", type: :view do
  before(:each) do
    assign(:ledger_credits, [
      LedgerCredit.create!(
        amount: "9.99",
        ledger_account: nil,
        ledger_entry: nil,
        description: "Description"
      ),
      LedgerCredit.create!(
        amount: "9.99",
        ledger_account: nil,
        ledger_entry: nil,
        description: "Description"
      )
    ])
  end

  it "renders a list of ledger_credits" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Description".to_s), count: 2
  end
end
