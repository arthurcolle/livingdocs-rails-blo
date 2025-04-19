require 'rails_helper'

RSpec.describe "ledger_credits/new", type: :view do
  before(:each) do
    assign(:ledger_credit, LedgerCredit.new(
      amount: "9.99",
      ledger_account: nil,
      ledger_entry: nil,
      description: "MyString"
    ))
  end

  it "renders new ledger_credit form" do
    render

    assert_select "form[action=?][method=?]", ledger_credits_path, "post" do

      assert_select "input[name=?]", "ledger_credit[amount]"

      assert_select "input[name=?]", "ledger_credit[ledger_account_id]"

      assert_select "input[name=?]", "ledger_credit[ledger_entry_id]"

      assert_select "input[name=?]", "ledger_credit[description]"
    end
  end
end
