require 'rails_helper'

RSpec.describe "ledger_debits/edit", type: :view do
  let(:ledger_debit) {
    LedgerDebit.create!(
      amount: "9.99",
      ledger_account: nil,
      ledger_entry: nil,
      description: "MyString"
    )
  }

  before(:each) do
    assign(:ledger_debit, ledger_debit)
  end

  it "renders the edit ledger_debit form" do
    render

    assert_select "form[action=?][method=?]", ledger_debit_path(ledger_debit), "post" do

      assert_select "input[name=?]", "ledger_debit[amount]"

      assert_select "input[name=?]", "ledger_debit[ledger_account_id]"

      assert_select "input[name=?]", "ledger_debit[ledger_entry_id]"

      assert_select "input[name=?]", "ledger_debit[description]"
    end
  end
end
