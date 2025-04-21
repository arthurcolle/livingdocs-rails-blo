class CreateIntegrationSettings < ActiveRecord::Migration[8.0]
  def change
    create_table :integration_settings do |t|
      t.references :integration, null: false, foreign_key: true
      t.string :key
      t.string :value

      t.timestamps
    end
  end
end
