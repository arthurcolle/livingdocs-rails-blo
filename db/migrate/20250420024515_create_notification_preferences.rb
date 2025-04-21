class CreateNotificationPreferences < ActiveRecord::Migration[8.0]
  def change
    create_table :notification_preferences do |t|
      t.references :user, null: false, foreign_key: true
      t.string :notification_type
      t.boolean :enabled
      t.string :channel

      t.timestamps
    end
  end
end
