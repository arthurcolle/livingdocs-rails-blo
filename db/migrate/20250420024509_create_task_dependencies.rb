class CreateTaskDependencies < ActiveRecord::Migration[8.0]
  def change
    create_table :task_dependencies do |t|
      t.references :task, null: false, foreign_key: { to_table: :tasks }
      t.references :depends_on_task, null: false, foreign_key: { to_table: :tasks }

      t.timestamps
    end
  end
end
