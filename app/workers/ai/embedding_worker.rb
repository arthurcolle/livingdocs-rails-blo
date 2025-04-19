module AI
  class EmbeddingWorker < ApplicationWorker
    sidekiq_options queue: :ai_embedding, retry: 3
    
    def perform(record_type, record_id, text_field, options = {})
      log("Generating embeddings for #{record_type} ##{record_id}")
      
      begin
        # Find the record
        record = record_type.constantize.find(record_id)
        text = record.send(text_field.to_sym)
        model = options[:model] || "text-embedding-ada-002"
        
        service = OpenAiService.new
        response = service.embeddings(
          text: text,
          model: model
        )
        
        embedding = response.dig("data", 0, "embedding")
        
        # Save the embedding to the database
        save_embedding(record, embedding, options)
        
        log("Successfully generated embeddings for #{record_type} ##{record_id}")
        response
      rescue ActiveRecord::RecordNotFound
        log("#{record_type} ##{record_id} not found")
      rescue => e
        log_error(e, { record_type: record_type, record_id: record_id, text_field: text_field, options: options })
        raise # Re-raise to trigger Sidekiq retry
      end
    end
    
    private
    
    def save_embedding(record, embedding, options)
      # Implementation to save embedding, e.g., to an Embedding model or directly on the record
      log("Saved embedding for #{record.class.name} ##{record.id}")
      
      # Here you would save this to your database
      # For example, if the record has an embedding field
      if record.respond_to?(:embedding=)
        record.update(embedding: embedding)
      else
        # Create a separate embedding record
        log("Record doesn't have an embedding field, consider adding one or creating a separate model")
      end
    end
  end
end