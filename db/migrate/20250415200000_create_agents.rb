class CreateAgents < ActiveRecord::Migration[7.0]
  def change
    create_table :agents do |t|
      t.string :name, null: false
      t.text :description
      t.string :status, default: 'idle'
      t.text :configuration, default: '{}'
      t.text :capabilities, default: '{}'
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
    
    add_index :agents, [:user_id, :name], unique: true
  end
end