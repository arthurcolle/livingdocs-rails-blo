class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :username
      t.string :email
      t.string :stripe_token
      t.string :google_token

      t.timestamps
    end
  end
end
