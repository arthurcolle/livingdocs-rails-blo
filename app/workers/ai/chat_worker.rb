module AI
  class ChatWorker < ApplicationWorker
    sidekiq_options queue: :ai_chat, retry: 3
    
    def perform(user_id, messages, options = {})
      log("Processing chat for user ##{user_id}")
      
      begin
        user = User.find(user_id)
        model = options[:model] || "gpt-4o"
        temperature = options[:temperature] || 0.7
        max_tokens = options[:max_tokens]
        
        service = OpenAiService.new
        response = service.chat(
          model: model,
          messages: messages,
          temperature: temperature,
          max_tokens: max_tokens
        )
        
        # Save the response to the database
        save_chat_response(user, messages, response, options)
        
        log("Successfully processed chat for user ##{user_id}")
        response
      rescue ActiveRecord::RecordNotFound
        log("User ##{user_id} not found")
      rescue => e
        log_error(e, { user_id: user_id, messages: messages, options: options })
        raise # Re-raise to trigger Sidekiq retry
      end
    end
    
    private
    
    def save_chat_response(user, messages, response, options)
      # Implementation to save chat history, e.g., to a ChatSession model
      content = response.dig("choices", 0, "message", "content")
      
      # Here you would save this to your database
      log("Saved chat response for user ##{user.id}: #{content.truncate(50) if content}")
    end
  end
end