json.extract! notification, :id, :user_id, :message, :read_at, :notification_type, :created_at, :updated_at
json.url notification_url(notification, format: :json)
