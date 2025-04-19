module Api
  module V1
    module Openai
      class ImagesController < Api::V1::Openai::BaseController
        def create
          # Validate parameters
          unless params[:prompt].present?
            return render_error('Prompt parameter is required')
          end
          
          # Get parameters with defaults
          prompt = params[:prompt]
          model = params[:model] || 'dall-e-3'
          size = params[:size] || '1024x1024'
          quality = params[:quality] || 'standard'
          
          begin
            # Use worker for async processing if specified
            if params[:async] && current_user
              job_id = AI::ImageGenerationWorker.perform_async(
                current_user.id,
                prompt,
                {
                  model: model,
                  size: size,
                  quality: quality
                }
              )
              
              render json: { 
                status: 'processing',
                job_id: job_id,
                message: 'Image generation request is being processed asynchronously.'
              }
            else
              # Direct API call
              response = openai_service.generate_image(
                prompt: prompt,
                model: model,
                size: size,
                quality: quality
              )
              
              render json: response
            end
          rescue => e
            render_error("Error processing image generation request: #{e.message}")
          end
        end
        
        def edit
          # Validate parameters
          unless params[:image].present? && params[:prompt].present?
            return render_error('Image and prompt parameters are required')
          end
          
          # Get the image file
          image_file = params[:image]
          mask_file = params[:mask]
          prompt = params[:prompt]
          
          begin
            # Prepare parameters for the API call
            parameters = {
              prompt: prompt,
              image: image_file
            }
            
            # Add mask if provided
            parameters[:mask] = mask_file if mask_file.present?
            
            # Call the OpenAI API
            response = client.images.edit(parameters: parameters)
            
            render json: response
          rescue => e
            render_error("Error processing image edit request: #{e.message}")
          end
        end
        
        def variations
          # Validate parameters
          unless params[:image].present?
            return render_error('Image parameter is required')
          end
          
          # Get the image file
          image_file = params[:image]
          n = params[:n] || 1
          
          begin
            # Call the OpenAI API
            response = client.images.variations(
              parameters: {
                image: image_file,
                n: n.to_i
              }
            )
            
            render json: response
          rescue => e
            render_error("Error processing image variations request: #{e.message}")
          end
        end
        
        private
        
        def client
          @client ||= OpenAI::Client.new
        end
      end
    end
  end
end