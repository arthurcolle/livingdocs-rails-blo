class CreateLedgerCredits < ActiveRecord::Migration[8.0]
  def change
    create_table :ledger_credits do |t|
      t.decimal :amount
      t.references :ledger_account, null: false, foreign_key: true
      t.references :ledger_entry, null: false, foreign_key: true
      t.string :description

      t.timestamps
    end
  end
end
