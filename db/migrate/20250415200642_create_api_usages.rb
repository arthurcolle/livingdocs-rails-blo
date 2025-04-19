class CreateApiUsages < ActiveRecord::Migration[8.0]
  def change
    create_table :api_usages do |t|
      t.references :user, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true
      t.references :agent, null: false, foreign_key: true
      t.references :agent_task, null: false, foreign_key: true
      t.string :model
      t.integer :tokens_input
      t.integer :tokens_output
      t.decimal :cost
      t.text :metadata

      t.timestamps
    end
  end
end
