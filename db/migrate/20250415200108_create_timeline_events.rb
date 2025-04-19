class CreateTimelineEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :timeline_events do |t|
      t.string :title
      t.text :description
      t.string :event_type
      t.string :object_type
      t.integer :object_id
      t.references :user, null: false, foreign_key: true
      t.datetime :happened_at
      t.text :metadata

      t.timestamps
    end
  end
end
