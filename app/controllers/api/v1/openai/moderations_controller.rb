module Api
  module V1
    module Openai
      class ModerationsController < Api::V1::Openai::BaseController
        def create
          # Validate parameters
          unless params[:input].present?
            return render_error('Input parameter is required')
          end
          
          # Get parameters
          input = params[:input]
          
          begin
            # Direct API call
            response = openai_service.moderate(text: input)
            
            render json: response
          rescue => e
            render_error("Error processing moderation request: #{e.message}")
          end
        end
      end
    end
  end
end