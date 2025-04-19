class CreateSemanticDocuments < ActiveRecord::Migration[8.0]
  def change
    create_table :semantic_documents do |t|
      t.string :document_type, null: false
      t.bigint :document_id, null: false
      t.jsonb :vector, null: false, default: []
      t.timestamps
    end
    add_index :semantic_documents, [:document_type, :document_id], unique: true
  end
end