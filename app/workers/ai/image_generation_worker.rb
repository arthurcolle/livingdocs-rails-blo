module AI
  class ImageGenerationWorker < ApplicationWorker
    sidekiq_options queue: :ai_image, retry: 3
    
    def perform(user_id, prompt, options = {})
      log("Generating image for user ##{user_id}")
      
      begin
        user = User.find(user_id)
        model = options[:model] || "dall-e-3"
        size = options[:size] || "1024x1024"
        quality = options[:quality] || "standard"
        
        service = OpenAiService.new
        response = service.generate_image(
          prompt: prompt,
          model: model,
          size: size,
          quality: quality
        )
        
        image_url = response.dig("data", 0, "url")
        
        # Save the image reference to the database
        save_generated_image(user, prompt, image_url, options)
        
        log("Successfully generated image for user ##{user_id}")
        response
      rescue ActiveRecord::RecordNotFound
        log("User ##{user_id} not found")
      rescue => e
        log_error(e, { user_id: user_id, prompt: prompt, options: options })
        raise # Re-raise to trigger Sidekiq retry
      end
    end
    
    private
    
    def save_generated_image(user, prompt, image_url, options)
      # Implementation to save image reference, e.g., to an Image model
      log("Saved image reference for user ##{user.id}: #{image_url}")
      
      # Here you would save this to your database
      # You might also want to download the image from the URL and store it,
      # or process it with ActiveStorage
    end
  end
end