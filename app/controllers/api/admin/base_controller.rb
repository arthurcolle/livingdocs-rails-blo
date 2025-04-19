module Api
  module Admin
    class BaseController < ApplicationController
      skip_before_action :verify_authenticity_token
      before_action :authenticate_admin_api_request!
      
      respond_to :json
      
      protected
      
      def authenticate_admin_api_request!
        authenticate_or_request_with_http_token do |token, _options|
          @current_admin_user = AdminUser.find_by(api_token: token)
          @current_admin_user.present?
        end
      end
      
      def current_admin_user
        @current_admin_user
      end
      
      def render_unauthorized
        render json: { error: 'Unauthorized access' }, status: :unauthorized
      end
      
      def render_forbidden
        render json: { error: 'Forbidden action' }, status: :forbidden
      end
      
      def render_not_found
        render json: { error: 'Resource not found' }, status: :not_found
      end
    end
  end
end