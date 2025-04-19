class CreateFileUploads < ActiveRecord::Migration[8.0]
  def change
    create_table :file_uploads do |t|
      t.string :name
      t.text :description
      t.string :file_type
      t.jsonb :metadata
      t.references :user, null: false, foreign_key: true
      t.datetime :uploaded_at

      t.timestamps
    end
  end
end
