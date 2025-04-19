class RecreateComments < ActiveRecord::Migration[8.0]
  def up
    # Drop the existing comments table if it exists
    drop_table :comments if table_exists?(:comments)
    
    # Create the comments table with correct references
    create_table :comments do |t|
      t.text :content
      t.references :article, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.references :parent_comment, null: true, foreign_key: { to_table: :comments }
      t.string :status, default: 'active'

      t.timestamps
    end
  end

  def down
    drop_table :comments if table_exists?(:comments)
  end
end
