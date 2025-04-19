json.extract! article_tagging, :id, :article_id, :tag_id, :user_id, :created_at, :updated_at
json.url article_tagging_url(article_tagging, format: :json)
