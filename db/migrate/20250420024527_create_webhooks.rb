class CreateWebhooks < ActiveRecord::Migration[8.0]
  def change
    create_table :webhooks do |t|
      t.string :url
      t.string :event
      t.boolean :active
      t.string :secret

      t.timestamps
    end
  end
end
