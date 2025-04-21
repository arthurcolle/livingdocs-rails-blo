json.extract! announcement, :id, :title, :body, :starts_at, :ends_at, :target_audience, :created_at, :updated_at
json.url announcement_url(announcement, format: :json)
