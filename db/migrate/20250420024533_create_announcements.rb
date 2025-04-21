class CreateAnnouncements < ActiveRecord::Migration[8.0]
  def change
    create_table :announcements do |t|
      t.string :title
      t.text :body
      t.datetime :starts_at
      t.datetime :ends_at
      t.string :target_audience

      t.timestamps
    end
  end
end
