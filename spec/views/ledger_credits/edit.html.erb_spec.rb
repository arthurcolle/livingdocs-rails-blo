require 'rails_helper'

RSpec.describe "ledger_credits/edit", type: :view do
  let(:ledger_credit) {
    LedgerCredit.create!(
      amount: "9.99",
      ledger_account: nil,
      ledger_entry: nil,
      description: "MyString"
    )
  }

  before(:each) do
    assign(:ledger_credit, ledger_credit)
  end

  it "renders the edit ledger_credit form" do
    render

    assert_select "form[action=?][method=?]", ledger_credit_path(ledger_credit), "post" do

      assert_select "input[name=?]", "ledger_credit[amount]"

      assert_select "input[name=?]", "ledger_credit[ledger_account_id]"

      assert_select "input[name=?]", "ledger_credit[ledger_entry_id]"

      assert_select "input[name=?]", "ledger_credit[description]"
    end
  end
end
