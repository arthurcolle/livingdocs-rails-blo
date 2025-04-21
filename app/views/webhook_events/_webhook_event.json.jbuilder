json.extract! webhook_event, :id, :webhook_id, :payload, :delivered_at, :status, :created_at, :updated_at
json.url webhook_event_url(webhook_event, format: :json)
