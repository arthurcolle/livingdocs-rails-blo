module Api
  module V1
    module Openai
      class ChatController < Api::V1::Openai::BaseController
        def create
          # Validate parameters
          unless params[:messages].present?
            return render_error('Messages parameter is required')
          end
          
          # Get parameters with defaults
          model = params[:model] || 'gpt-4o'
          messages = params[:messages]
          temperature = params[:temperature] || 0.7
          max_tokens = params[:max_tokens]
          
          begin
            # Use worker for async processing if specified
            if params[:async] && current_user
              job_id = AI::ChatWorker.perform_async(
                current_user.id,
                messages,
                {
                  model: model,
                  temperature: temperature,
                  max_tokens: max_tokens
                }
              )
              
              render json: { 
                status: 'processing',
                job_id: job_id,
                message: 'Chat request is being processed asynchronously.'
              }
            else
              # Direct API call
              response = openai_service.chat(
                model: model,
                messages: messages,
                temperature: temperature,
                max_tokens: max_tokens
              )
              
              render json: response
            end
          rescue => e
            render_error("Error processing chat request: #{e.message}")
          end
        end
        
        def stream
          # Validate parameters
          unless params[:messages].present?
            return render_error('Messages parameter is required')
          end
          
          # Get parameters with defaults
          model = params[:model] || 'gpt-4o'
          messages = params[:messages]
          temperature = params[:temperature] || 0.7
          
          # Stream requires different response handling
          response.headers['Content-Type'] = 'text/event-stream'
          response.headers['Cache-Control'] = 'no-cache'
          response.headers['Connection'] = 'keep-alive'
          
          begin
            # Set up streaming
            streamer = proc do |chunk|
              # Format as SSE
              if chunk.dig("choices", 0, "delta", "content")
                content = chunk.dig("choices", 0, "delta", "content")
                response.stream.write("data: #{content}\n\n")
              end
            end
            
            # Process the stream
            openai_service.stream_chat(
              model: model,
              messages: messages,
              temperature: temperature,
              &streamer
            )
            
            # Send an end event
            response.stream.write("event: done\ndata: \n\n")
          rescue => e
            response.stream.write("event: error\ndata: #{e.message}\n\n")
          ensure
            response.stream.close
          end
        end
      end
    end
  end
end