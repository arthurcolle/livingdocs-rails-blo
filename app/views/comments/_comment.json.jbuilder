json.extract! comment, :id, :content, :article_id, :user_id, :parent_comment_id, :status, :created_at, :updated_at
json.url comment_url(comment, format: :json)
