class CreateTaskTemplates < ActiveRecord::Migration[8.0]
  def change
    create_table :task_templates do |t|
      t.string :name
      t.text :description
      t.text :template

      t.timestamps
    end
  end
end
