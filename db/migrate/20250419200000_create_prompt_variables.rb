class CreatePromptVariables < ActiveRecord::Migration[8.0]
  def change
    create_table :prompt_variables do |t|
      t.references :prompt, null: false, foreign_key: true
      t.string :name, null: false
      t.string :default_value
      t.text :description
      t.timestamps
    end
    add_index :prompt_variables, [:prompt_id, :name], unique: true
  end
end