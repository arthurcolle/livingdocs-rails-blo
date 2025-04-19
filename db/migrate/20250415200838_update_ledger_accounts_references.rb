class UpdateLedgerAccountsReferences < ActiveRecord::Migration[8.0]
  def change
    change_column_null :ledger_accounts, :user_id, true
    change_column_null :ledger_accounts, :organization_id, true
  end
end
