class CreateWebhookEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :webhook_events do |t|
      t.references :webhook, null: false, foreign_key: true
      t.text :payload
      t.datetime :delivered_at
      t.string :status

      t.timestamps
    end
  end
end
