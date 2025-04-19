json.extract! api_key, :id, :organization_id, :user_id, :name, :key, :scopes, :last_used_at, :expires_at, :status, :created_at, :updated_at
json.url api_key_url(api_key, format: :json)
