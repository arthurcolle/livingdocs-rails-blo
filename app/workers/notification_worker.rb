class NotificationWorker < ApplicationWorker
  sidekiq_options queue: :notifications, retry: 3
  
  def perform(user_id, notification_type, content = {})
    log("Sending #{notification_type} notification to user ##{user_id}")
    
    begin
      user = User.find(user_id)
      
      # Process notification based on type
      case notification_type.to_sym
      when :email
        send_email_notification(user, content)
      when :in_app
        create_in_app_notification(user, content)
      when :push
        send_push_notification(user, content)
      else
        log("Unknown notification type: #{notification_type}")
      end
      
      log("Successfully sent #{notification_type} notification to user ##{user_id}")
    rescue ActiveRecord::RecordNotFound
      log("User ##{user_id} not found")
    rescue => e
      log_error(e, { user_id: user_id, notification_type: notification_type, content: content })
      raise # Re-raise to trigger Sidekiq retry
    end
  end
  
  private
  
  def send_email_notification(user, content)
    # Implementation for email notification
    log("Sending email to #{user.email}")
  end
  
  def create_in_app_notification(user, content)
    # Implementation for in-app notification
    log("Creating in-app notification for user ##{user.id}")
  end
  
  def send_push_notification(user, content)
    # Implementation for push notification
    log("Sending push notification to user ##{user.id}")
  end
end