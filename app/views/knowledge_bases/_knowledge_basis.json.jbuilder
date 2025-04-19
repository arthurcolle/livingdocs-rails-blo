json.extract! knowledge_basis, :id, :name, :slug, :description, :organization_id, :team_id, :visibility, :category, :tags, :created_at, :updated_at
json.url knowledge_basis_url(knowledge_basis, format: :json)
