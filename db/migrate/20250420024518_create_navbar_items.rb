class CreateNavbarItems < ActiveRecord::Migration[8.0]
  def change
    create_table :navbar_items do |t|
      t.string :name
      t.string :url
      t.integer :position
      t.string :icon
      t.boolean :visible

      t.timestamps
    end
  end
end
