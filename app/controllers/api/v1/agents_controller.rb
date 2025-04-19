module Api
  module V1
    class AgentsController < ApplicationController
      before_action :authenticate_user!
      before_action :set_agent, only: [:show, :update, :destroy, :execute]
      skip_before_action :verify_authenticity_token, if: -> { request.format.json? }

      def index
        @agents = current_user.agents.order(created_at: :desc)
        render json: @agents
      end

      def show
        render json: {
          agent: @agent,
          tasks: @agent.agent_tasks.order(created_at: :desc).limit(10)
        }
      end

      def create
        @agent = current_user.agents.new(agent_params)

        if @agent.save
          render json: @agent, status: :created
        else
          render json: { errors: @agent.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        if @agent.update(agent_params)
          render json: @agent
        else
          render json: { errors: @agent.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        @agent.destroy
        head :no_content
      end

      def execute
        task_name = params[:task_name]
        input = params[:input] || {}

        unless @agent.available?
          render json: { error: 'Agent is currently unavailable' }, status: :unprocessable_entity
          return
        end

        task = @agent.execute(task_name, input)
        render json: task, status: :accepted
      end

      private

      def set_agent
        @agent = current_user.agents.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: 'Agent not found' }, status: :not_found
      end

      def agent_params
        params.require(:agent).permit(
          :name, 
          :description, 
          :status,
          configuration: [:max_tokens, :temperature, :timeout, :model],
          capabilities: [:memory, :internet_access, :file_access, { tools: [] }]
        )
      end
    end
  end
end