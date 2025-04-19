class EnhanceSemanticDocumentsForPgvector < ActiveRecord::Migration[8.0]
  def change
    # For PostgreSQL without pgvector extension, we'll continue to use jsonb
    # But we can add an efficient index for JSON querying
    
    # Add GIN index to vector column to enable faster JSON operations
    add_index :semantic_documents, :vector, using: :gin
  end
end