class CreateActivityLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :activity_logs do |t|
      t.string :action
      t.string :actor_type
      t.integer :actor_id
      t.string :target_type
      t.integer :target_id
      t.text :metadata
      t.references :organization, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
