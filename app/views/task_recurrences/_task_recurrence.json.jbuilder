json.extract! task_recurrence, :id, :task_id, :rule, :next_occurrence, :created_at, :updated_at
json.url task_recurrence_url(task_recurrence, format: :json)
