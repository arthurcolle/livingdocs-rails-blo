class CreateLedgerEntries < ActiveRecord::Migration[8.0]
  def change
    create_table :ledger_entries do |t|
      t.string :entry_type
      t.decimal :amount
      t.datetime :entry_date
      t.references :ledger_account, null: false, foreign_key: true
      t.string :description
      t.string :reference_type
      t.integer :reference_id
      t.boolean :processed
      t.string :status
      t.text :metadata

      t.timestamps
    end
  end
end
