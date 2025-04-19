class CreateArticles < ActiveRecord::Migration[8.0]
  def change
    create_table :articles do |t|
      t.string :title
      t.string :slug
      t.text :content
      t.text :summary
      t.references :knowledge_base, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.datetime :published_at
      t.string :status
      t.integer :view_count
      t.integer :upvotes

      t.timestamps
    end
  end
end
