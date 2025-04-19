class CreateTeams < ActiveRecord::Migration[8.0]
  def change
    create_table :teams do |t|
      t.string :name
      t.string :slug
      t.text :description
      t.references :organization, null: false, foreign_key: true
      t.string :avatar
      t.text :settings
      t.string :visibility

      t.timestamps
    end
  end
end
