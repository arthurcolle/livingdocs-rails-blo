class CreateNavbarPermissions < ActiveRecord::Migration[8.0]
  def change
    create_table :navbar_permissions do |t|
      t.references :navbar_item, null: false, foreign_key: true
      t.string :role
      t.boolean :allowed

      t.timestamps
    end
  end
end
