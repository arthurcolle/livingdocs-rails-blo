class CreateIntegrations < ActiveRecord::Migration[8.0]
  def change
    create_table :integrations do |t|
      t.string :name
      t.string :provider
      t.boolean :active
      t.text :settings

      t.timestamps
    end
  end
end
