class CreateCodeChanges < ActiveRecord::Migration[8.0]
  def change
    create_table :code_changes do |t|
      t.string :path
      t.text :previous_content
      t.text :new_content
      t.references :admin_user, null: false, foreign_key: true
      t.string :change_type

      t.timestamps
    end
  end
end
