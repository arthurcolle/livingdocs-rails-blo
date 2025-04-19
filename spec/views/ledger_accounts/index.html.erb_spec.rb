require 'rails_helper'

RSpec.describe "ledger_accounts/index", type: :view do
  before(:each) do
    assign(:ledger_accounts, [
      LedgerAccount.create!(
        name: "Name",
        account_type: "Account Type",
        user: nil,
        organization: nil,
        balance: "9.99",
        status: "Status",
        metadata: "MyText"
      ),
      LedgerAccount.create!(
        name: "Name",
        account_type: "Account Type",
        user: nil,
        organization: nil,
        balance: "9.99",
        status: "Status",
        metadata: "MyText"
      )
    ])
  end

  it "renders a list of ledger_accounts" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("Name".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Account Type".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(nil.to_s), count: 2
    assert_select cell_selector, text: Regexp.new("9.99".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("Status".to_s), count: 2
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
  end
end
