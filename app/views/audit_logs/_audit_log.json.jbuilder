json.extract! audit_log, :id, :user_id, :action, :auditable_type, :auditable_id, :details, :created_at, :created_at, :updated_at
json.url audit_log_url(audit_log, format: :json)
