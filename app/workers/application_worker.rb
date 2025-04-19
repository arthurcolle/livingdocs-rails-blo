class ApplicationWorker
  include Sidekiq::Worker
  
  # Default settings
  sidekiq_options retry: 3, backtrace: true
  
  # Helper to schedule a job in the future
  def self.schedule(wait_time = 0, *args)
    perform_in(wait_time, *args)
  end
  
  # Helper to schedule a unique job
  def self.schedule_unique(wait_time = 0, *args)
    jid = perform_in(wait_time, *args)
    { jid: jid, args: args }
  end
  
  # Simple logging helper
  def log(message)
    Rails.logger.info("#{self.class.name}: #{message}")
  end
  
  # Error logging helper
  def log_error(error, context = {})
    Rails.logger.error("#{self.class.name} Error: #{error.message}")
    Rails.logger.error(error.backtrace.join("\n"))
    Rails.logger.error("Context: #{context.inspect}")
  end
end