class CreateTaskRecurrences < ActiveRecord::Migration[8.0]
  def change
    create_table :task_recurrences do |t|
      t.references :task, null: false, foreign_key: true
      t.string :rule
      t.datetime :next_occurrence

      t.timestamps
    end
  end
end
