module Api
  module V1
    module Openai
      class EmbeddingsController < Api::V1::Openai::BaseController
        def create
          # Validate parameters
          unless params[:input].present?
            return render_error('Input parameter is required')
          end
          
          # Get parameters with defaults
          input = params[:input]
          model = params[:model] || 'text-embedding-ada-002'
          
          begin
            # Direct API call
            response = openai_service.embeddings(
              text: input,
              model: model
            )
            
            render json: response
          rescue => e
            render_error("Error processing embeddings request: #{e.message}")
          end
        end
      end
    end
  end
end