class CreateNotificationDeliveries < ActiveRecord::Migration[8.0]
  def change
    create_table :notification_deliveries do |t|
      t.references :notification, null: false, foreign_key: true
      t.string :channel
      t.datetime :delivered_at
      t.string :status

      t.timestamps
    end
  end
end
