require 'rails_helper'

RSpec.describe "ledger_debits/new", type: :view do
  before(:each) do
    assign(:ledger_debit, LedgerDebit.new(
      amount: "9.99",
      ledger_account: nil,
      ledger_entry: nil,
      description: "MyString"
    ))
  end

  it "renders new ledger_debit form" do
    render

    assert_select "form[action=?][method=?]", ledger_debits_path, "post" do

      assert_select "input[name=?]", "ledger_debit[amount]"

      assert_select "input[name=?]", "ledger_debit[ledger_account_id]"

      assert_select "input[name=?]", "ledger_debit[ledger_entry_id]"

      assert_select "input[name=?]", "ledger_debit[description]"
    end
  end
end
