class CreateAgentTasks < ActiveRecord::Migration[7.0]
  def change
    create_table :agent_tasks do |t|
      t.references :agent, null: false, foreign_key: true
      t.string :name, null: false
      t.text :input, default: '{}'
      t.text :output, default: '{}'
      t.string :status, default: 'pending'

      t.timestamps
    end
    
    add_index :agent_tasks, [:agent_id, :created_at]
  end
end