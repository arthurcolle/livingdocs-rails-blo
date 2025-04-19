require 'sidekiq'

# Configure Sidekiq client
Sidekiq.configure_client do |config|
  config.redis = { url: ENV.fetch('REDIS_URL', 'redis://localhost:6379/0') }
end

# Configure Sidekiq server
Sidekiq.configure_server do |config|
  config.redis = { url: ENV.fetch('REDIS_URL', 'redis://localhost:6379/0') }
end

# Sidekiq::Worker.queuing_classes is not available in newer Sidekiq versions
# We'll register queues manually as needed