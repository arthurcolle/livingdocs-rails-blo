module Api
  module V1
    class ItemsController < ApplicationController
      skip_before_action :verify_authenticity_token
      
      def index
        render json: { items: [
          { id: 1, name: 'Item 1' },
          { id: 2, name: 'Item 2' }
        ]}
      end
      
      def show
        render json: { id: params[:id], name: "Item #{params[:id]}" }
      end
      
      def create
        render json: { id: 3, name: params[:name] || 'New Item' }, status: :created
      end
    end
  end
end