module AI
  class ModerationWorker < ApplicationWorker
    sidekiq_options queue: :ai_moderation, retry: 3
    
    def perform(content_type, content_id, text_field, options = {})
      log("Moderating #{content_type} ##{content_id}")
      
      begin
        # Find the content
        content = content_type.constantize.find(content_id)
        text = content.send(text_field.to_sym)
        
        service = OpenAiService.new
        response = service.moderate(text: text)
        
        # Process the moderation results
        results = response["results"][0]
        flagged = results["flagged"]
        categories = results["categories"].select { |_, v| v }.keys
        category_scores = results["category_scores"]
        
        # Save the moderation result
        save_moderation_result(content, flagged, categories, category_scores, options)
        
        # Take action if content is flagged
        handle_flagged_content(content, flagged, categories, category_scores, options) if flagged
        
        log("Successfully moderated #{content_type} ##{content_id}, flagged: #{flagged}")
        response
      rescue ActiveRecord::RecordNotFound
        log("#{content_type} ##{content_id} not found")
      rescue => e
        log_error(e, { content_type: content_type, content_id: content_id, text_field: text_field, options: options })
        raise # Re-raise to trigger Sidekiq retry
      end
    end
    
    private
    
    def save_moderation_result(content, flagged, categories, category_scores, options)
      # Implementation to save moderation result
      log("Saved moderation result for #{content.class.name} ##{content.id}, flagged: #{flagged}")
      
      # Here you would save this to your database
      # For example, if the content has moderation fields
      if content.respond_to?(:update_moderation)
        content.update_moderation(flagged: flagged, categories: categories, category_scores: category_scores)
      else
        # Log that you might want to add these fields
        log("Content doesn't have moderation fields, consider adding them")
      end
    end
    
    def handle_flagged_content(content, flagged, categories, category_scores, options)
      # Implementation to handle flagged content
      auto_hide = options[:auto_hide] || false
      notify_admin = options[:notify_admin] || true
      threshold = options[:threshold] || 0.9
      
      log("Handling flagged content for #{content.class.name} ##{content.id}")
      
      # Auto-hide content if configured and if any category score exceeds threshold
      if auto_hide && category_scores.any? { |_, score| score > threshold }
        if content.respond_to?(:hidden=)
          content.update(hidden: true)
          log("Auto-hidden #{content.class.name} ##{content.id}")
        else
          log("Content doesn't have a hidden field, can't auto-hide")
        end
      end
      
      # Notify admin if configured
      if notify_admin
        # Here you would notify admins, e.g., via email or in-app notification
        log("Notification about flagged content sent to admins")
        
        # Example: Schedule a notification for admins
        # NotificationWorker.perform_async(admin_id, :flagged_content, {
        #   content_type: content.class.name,
        #   content_id: content.id,
        #   categories: categories
        # })
      end
    end
  end
end