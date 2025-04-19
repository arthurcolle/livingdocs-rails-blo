json.extract! llm_model, :id, :name, :slug, :organization_id, :model_type, :context_window, :max_tokens_input, :max_tokens_output, :input_price_per_token, :output_price_per_token, :capabilities, :settings, :status, :created_at, :updated_at
json.url llm_model_url(llm_model, format: :json)
