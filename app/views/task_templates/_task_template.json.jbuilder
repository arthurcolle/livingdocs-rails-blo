json.extract! task_template, :id, :name, :description, :template, :created_at, :updated_at
json.url task_template_url(task_template, format: :json)
