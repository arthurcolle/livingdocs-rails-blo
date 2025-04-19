class AddOmniauthToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :google_uid, :string
    # google_token is already in the original users table
    # add_column :users, :google_token, :string
    add_column :users, :admin, :boolean
  end
end
