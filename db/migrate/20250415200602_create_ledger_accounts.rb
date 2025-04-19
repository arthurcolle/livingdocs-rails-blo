class CreateLedgerAccounts < ActiveRecord::Migration[8.0]
  def change
    create_table :ledger_accounts do |t|
      t.string :name
      t.string :account_type
      t.references :user, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true
      t.decimal :balance
      t.string :status
      t.text :metadata

      t.timestamps
    end
  end
end
