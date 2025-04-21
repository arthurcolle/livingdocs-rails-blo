json.extract! notification_preference, :id, :user_id, :notification_type, :enabled, :channel, :created_at, :updated_at
json.url notification_preference_url(notification_preference, format: :json)
