module Api
  module V1
    module Openai
      class BaseController < ApplicationController
        skip_before_action :verify_authenticity_token
        before_action :authenticate_api_request!
        
        respond_to :json
        
        protected
        
        def authenticate_api_request!
          # Implement your API authentication method here
          # This is a simple token-based authentication example
          api_key = request.headers['X-API-Key']
          
          unless api_key.present? && valid_api_key?(api_key)
            render json: { error: 'Unauthorized. Invalid API key.' }, status: :unauthorized
            return
          end
          
          # Set current user if needed
          @current_user = User.find_by(api_token: api_key)
        end
        
        def valid_api_key?(key)
          # Check if the API key is valid
          # You could check against a list of valid keys or against user tokens
          User.exists?(api_token: key)
        end
        
        def current_user
          @current_user
        end
        
        def render_error(message, status = :unprocessable_entity)
          render json: { error: message }, status: status
        end
        
        def render_not_found
          render json: { error: 'Resource not found' }, status: :not_found
        end
        
        def render_rate_limit_exceeded
          render json: { error: 'Rate limit exceeded' }, status: :too_many_requests
        end
        
        def openai_service
          @openai_service ||= OpenAiService.new
        end
      end
    end
  end
end