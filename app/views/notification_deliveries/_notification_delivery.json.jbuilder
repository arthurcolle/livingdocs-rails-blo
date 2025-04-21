json.extract! notification_delivery, :id, :notification_id, :channel, :delivered_at, :status, :created_at, :updated_at
json.url notification_delivery_url(notification_delivery, format: :json)
