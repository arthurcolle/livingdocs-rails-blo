class CreateTags < ActiveRecord::Migration[8.0]
  def change
    create_table :tags do |t|
      t.string :name
      t.string :slug
      t.text :description
      t.references :organization, null: false, foreign_key: true
      t.integer :usage_count

      t.timestamps
    end
  end
end
