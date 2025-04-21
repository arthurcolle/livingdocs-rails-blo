json.extract! task_assignment, :id, :task_id, :user_id, :assigned_at, :created_at, :updated_at
json.url task_assignment_url(task_assignment, format: :json)
