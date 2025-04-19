json.extract! project, :id, :name, :slug, :description, :team_id, :organization_id, :status, :start_date, :end_date, :priority, :created_at, :updated_at
json.url project_url(project, format: :json)
