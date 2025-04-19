class CreateKnowledgeBases < ActiveRecord::Migration[8.0]
  def change
    create_table :knowledge_bases do |t|
      t.string :name
      t.string :slug
      t.text :description
      t.references :organization, null: false, foreign_key: true
      t.references :team, null: false, foreign_key: true
      t.string :visibility
      t.string :category
      t.string :tags

      t.timestamps
    end
  end
end
