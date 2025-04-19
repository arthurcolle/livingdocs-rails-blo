class AgentTasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_agent
  before_action :set_task, only: [:show, :destroy]

  def index
    @tasks = @agent.agent_tasks.order(created_at: :desc).page(params[:page]).per(20)
    respond_to do |format|
      format.html
      format.json { render json: @tasks }
    end
  end

  def show
    respond_to do |format|
      format.html
      format.json { render json: @task }
    end
  end

  def create
    @task = @agent.execute(task_params[:name], task_params[:input] || {})

    respond_to do |format|
      format.html { redirect_to agent_task_path(@agent, @task), notice: 'Task has been queued.' }
      format.json { render json: @task, status: :accepted }
    end
  end

  def destroy
    @task.destroy
    respond_to do |format|
      format.html { redirect_to agent_tasks_path(@agent), notice: 'Task was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  private

  def set_agent
    @agent = current_user.agents.find(params[:agent_id])
  end

  def set_task
    @task = @agent.agent_tasks.find(params[:id])
  end

  def task_params
    params.require(:agent_task).permit(:name, input: {})
  end
end