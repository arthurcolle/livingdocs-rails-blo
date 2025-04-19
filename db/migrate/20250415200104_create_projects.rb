class CreateProjects < ActiveRecord::Migration[8.0]
  def change
    create_table :projects do |t|
      t.string :name
      t.string :slug
      t.text :description
      t.references :team, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true
      t.string :status
      t.date :start_date
      t.date :end_date
      t.string :priority

      t.timestamps
    end
  end
end
