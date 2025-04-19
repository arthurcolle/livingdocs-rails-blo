class CreateLlmModels < ActiveRecord::Migration[8.0]
  def change
    create_table :llm_models do |t|
      t.string :name
      t.string :slug
      t.references :organization, null: false, foreign_key: true
      t.string :model_type
      t.integer :context_window
      t.integer :max_tokens_input
      t.integer :max_tokens_output
      t.decimal :input_price_per_token
      t.decimal :output_price_per_token
      t.text :capabilities
      t.text :settings
      t.string :status

      t.timestamps
    end
  end
end
