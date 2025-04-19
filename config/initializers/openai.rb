require 'openai'

OpenAI.configure do |config|
  config.access_token = ENV.fetch('OPENAI_API_KEY', nil)
  config.admin_token = ENV.fetch('OPENAI_ADMIN_TOKEN', nil) # Optional
  config.organization_id = ENV.fetch('OPENAI_ORGANIZATION_ID', nil) # Optional
  config.request_timeout = 120 # Timeout in seconds
  config.log_errors = Rails.env.development? # Only log errors in development
end