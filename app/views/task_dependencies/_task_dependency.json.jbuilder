json.extract! task_dependency, :id, :task_id, :depends_on_task_id, :created_at, :updated_at
json.url task_dependency_url(task_dependency, format: :json)
