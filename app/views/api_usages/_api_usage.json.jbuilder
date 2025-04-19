json.extract! api_usage, :id, :user_id, :organization_id, :agent_id, :agent_task_id, :model, :tokens_input, :tokens_output, :cost, :metadata, :created_at, :updated_at
json.url api_usage_url(api_usage, format: :json)
