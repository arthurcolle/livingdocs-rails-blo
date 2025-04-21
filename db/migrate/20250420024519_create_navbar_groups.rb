class CreateNavbarGroups < ActiveRecord::Migration[8.0]
  def change
    create_table :navbar_groups do |t|
      t.string :name
      t.integer :position

      t.timestamps
    end
  end
end
