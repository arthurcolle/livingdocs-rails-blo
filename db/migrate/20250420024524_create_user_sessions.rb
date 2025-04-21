class CreateUserSessions < ActiveRecord::Migration[8.0]
  def change
    create_table :user_sessions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :session_token
      t.string :device
      t.datetime :last_seen_at

      t.timestamps
    end
  end
end
