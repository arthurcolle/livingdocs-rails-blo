json.extract! team, :id, :name, :slug, :description, :organization_id, :avatar, :settings, :visibility, :created_at, :updated_at
json.url team_url(team, format: :json)
