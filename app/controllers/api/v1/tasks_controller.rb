module Api
  module V1
    class TasksController < ApplicationController
      before_action :authenticate_user!
      before_action :set_agent
      before_action :set_task, only: [:show, :update, :destroy]
      skip_before_action :verify_authenticity_token, if: -> { request.format.json? }

      def index
        @tasks = @agent.agent_tasks.order(created_at: :desc)
        include_schemas = params[:include_schemas].present?
        
        render json: @tasks.as_json(methods: include_schemas ? [:available_output_types, :schema_details] : [])
      end

      def show
        include_schemas = params[:include_schemas].present?
        
        render json: @task.as_json(
          methods: include_schemas ? [:available_output_types, :schema_details] : [],
          include: { agent: { only: [:id, :name] } }
        )
      end

      def create
        task_name = task_params[:name]
        input = task_params[:input] || {}
        
        unless @agent.available?
          render json: { error: 'Agent is currently unavailable' }, status: :unprocessable_entity
          return
        end

        @task = @agent.execute(task_name, input)
        render json: @task, status: :accepted
      end
      
      def update
        if task_params[:status] == 'completed' && task_params[:output_type].present?
          begin
            @task.complete_with(task_params[:output_type], task_params[:output_data])
            render json: @task
          rescue ArgumentError => e
            render json: { error: e.message }, status: :unprocessable_entity
          end
        elsif task_params[:status] == 'failed' && task_params[:error_message].present?
          @task.fail(task_params[:error_message])
          render json: @task
        else
          render json: { error: 'Invalid update parameters' }, status: :unprocessable_entity
        end
      end

      def destroy
        @task.destroy
        head :no_content
      end

      private

      def set_agent
        @agent = current_user.agents.find(params[:agent_id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: 'Agent not found' }, status: :not_found
      end

      def set_task
        @task = @agent.agent_tasks.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: 'Task not found' }, status: :not_found
      end

      def task_params
        params.require(:task).permit(
          :name, 
          :status, 
          :output_type, 
          :error_message,
          input: {},
          output_data: {}
        )
      end
    end
  end
end