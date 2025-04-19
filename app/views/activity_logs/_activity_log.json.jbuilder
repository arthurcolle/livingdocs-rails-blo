json.extract! activity_log, :id, :action, :actor_type, :actor_id, :target_type, :target_id, :metadata, :organization_id, :user_id, :created_at, :updated_at
json.url activity_log_url(activity_log, format: :json)
