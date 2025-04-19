json.extract! user, :id, :username, :email, :stripe_token, :google_token, :created_at, :updated_at
json.url user_url(user, format: :json)
