json.extract! article, :id, :title, :slug, :content, :summary, :knowledge_base_id, :user_id, :published_at, :status, :view_count, :upvotes, :created_at, :updated_at
json.url article_url(article, format: :json)
