require 'rails_helper'

RSpec.describe "ledger_accounts/edit", type: :view do
  let(:ledger_account) {
    LedgerAccount.create!(
      name: "MyString",
      account_type: "MyString",
      user: nil,
      organization: nil,
      balance: "9.99",
      status: "MyString",
      metadata: "MyText"
    )
  }

  before(:each) do
    assign(:ledger_account, ledger_account)
  end

  it "renders the edit ledger_account form" do
    render

    assert_select "form[action=?][method=?]", ledger_account_path(ledger_account), "post" do

      assert_select "input[name=?]", "ledger_account[name]"

      assert_select "input[name=?]", "ledger_account[account_type]"

      assert_select "input[name=?]", "ledger_account[user_id]"

      assert_select "input[name=?]", "ledger_account[organization_id]"

      assert_select "input[name=?]", "ledger_account[balance]"

      assert_select "input[name=?]", "ledger_account[status]"

      assert_select "textarea[name=?]", "ledger_account[metadata]"
    end
  end
end
