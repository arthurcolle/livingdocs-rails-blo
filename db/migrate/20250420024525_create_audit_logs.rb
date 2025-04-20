class CreateAuditLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :audit_logs do |t|
      t.references :user, null: false, foreign_key: true
      t.string :action
      t.string :auditable_type
      t.integer :auditable_id
      t.text :details
      t.datetime :created_at

      t.timestamps
    end
  end
end
