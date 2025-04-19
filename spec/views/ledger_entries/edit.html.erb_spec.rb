require 'rails_helper'

RSpec.describe "ledger_entries/edit", type: :view do
  let(:ledger_entry) {
    LedgerEntry.create!(
      entry_type: "MyString",
      amount: "9.99",
      ledger_account: nil,
      description: "MyString",
      reference_type: "MyString",
      reference_id: 1,
      processed: false,
      status: "MyString",
      metadata: "MyText"
    )
  }

  before(:each) do
    assign(:ledger_entry, ledger_entry)
  end

  it "renders the edit ledger_entry form" do
    render

    assert_select "form[action=?][method=?]", ledger_entry_path(ledger_entry), "post" do

      assert_select "input[name=?]", "ledger_entry[entry_type]"

      assert_select "input[name=?]", "ledger_entry[amount]"

      assert_select "input[name=?]", "ledger_entry[ledger_account_id]"

      assert_select "input[name=?]", "ledger_entry[description]"

      assert_select "input[name=?]", "ledger_entry[reference_type]"

      assert_select "input[name=?]", "ledger_entry[reference_id]"

      assert_select "input[name=?]", "ledger_entry[processed]"

      assert_select "input[name=?]", "ledger_entry[status]"

      assert_select "textarea[name=?]", "ledger_entry[metadata]"
    end
  end
end
