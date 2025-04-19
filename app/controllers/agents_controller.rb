class AgentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_agent, only: [:show, :edit, :update, :destroy, :execute]

  def index
    @agents = current_user.agents.order(created_at: :desc)
    respond_to do |format|
      format.html
      format.json { render json: @agents }
    end
  end

  def show
    @tasks = @agent.agent_tasks.order(created_at: :desc).limit(10)
    respond_to do |format|
      format.html
      format.json { render json: { agent: @agent, tasks: @tasks } }
    end
  end

  def new
    @agent = Agent.new
  end

  def edit
  end

  def create
    @agent = current_user.agents.new(agent_params)

    respond_to do |format|
      if @agent.save
        format.html { redirect_to @agent, notice: 'Agent was successfully created.' }
        format.json { render :show, status: :created, location: @agent }
      else
        format.html { render :new }
        format.json { render json: @agent.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @agent.update(agent_params)
        format.html { redirect_to @agent, notice: 'Agent was successfully updated.' }
        format.json { render :show, status: :ok, location: @agent }
      else
        format.html { render :edit }
        format.json { render json: @agent.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @agent.destroy
    respond_to do |format|
      format.html { redirect_to agents_path, notice: 'Agent was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  def execute
    task_name = params[:task_name]
    input = params[:input] || {}

    unless @agent.available?
      respond_to do |format|
        format.html { redirect_to @agent, alert: 'Agent is currently unavailable.' }
        format.json { render json: { error: 'Agent is unavailable' }, status: :unprocessable_entity }
      end
      return
    end

    task = @agent.execute(task_name, input)

    respond_to do |format|
      format.html { redirect_to @agent, notice: 'Task has been queued.' }
      format.json { render json: task, status: :accepted }
    end
  end

  private

  def set_agent
    @agent = current_user.agents.find(params[:id])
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