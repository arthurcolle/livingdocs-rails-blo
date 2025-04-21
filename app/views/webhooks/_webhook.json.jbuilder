json.extract! webhook, :id, :url, :event, :active, :secret, :created_at, :updated_at
json.url webhook_url(webhook, format: :json)
