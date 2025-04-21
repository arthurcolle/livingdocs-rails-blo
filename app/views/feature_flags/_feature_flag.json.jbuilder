json.extract! feature_flag, :id, :name, :enabled, :description, :created_at, :updated_at
json.url feature_flag_url(feature_flag, format: :json)
