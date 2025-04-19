class PromptsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_prompt, only: [:show, :edit, :update, :destroy, :run]
  
  def index
    @prompts = Prompt.recent
  end
  
  def show
    @variables = @prompt.prompt_variables
  end
  
  def new
    @prompt = Prompt.new
  end
  
  def edit
    authorize_prompt_owner
    @prompt.extract_variables
  end
  
  def create
    @prompt = Prompt.new(prompt_params)
    @prompt.user = current_user
    @prompt.extract_variables
    
    if @prompt.save
      redirect_to @prompt, notice: 'Prompt was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def update
    authorize_prompt_owner
    
    if @prompt.update(prompt_params)
      @prompt.extract_variables
      @prompt.save
      redirect_to @prompt, notice: 'Prompt was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    authorize_prompt_owner
    @prompt.destroy
    redirect_to prompts_url, notice: 'Prompt was successfully destroyed.'
  end
  
  # Execute or preview the prompt (using OpenAI service)
  def run
    # Parse variable values from form if provided
    variable_values = {}
    if params[:variables].present?
      params[:variables].each do |name, value|
        variable_values[name.to_sym] = value if value.present?
      end
    end
    
    # Render the prompt with variables
    @rendered_body = @prompt.render_with_variables(variable_values)
    
    # Send to LLM if actually running (not just preview)
    if params[:execute] == 'true'
      begin
        service = OpenAiService.new
        messages = [{ role: 'user', content: @rendered_body }]
        response = service.chat(model: 'gpt-3.5-turbo', messages: messages)
        @response_content = response.dig('choices', 0, 'message', 'content')
      rescue => e
        @error = "Error: #{e.message}"
      end
    end
    
    @variables = @prompt.prompt_variables
    render :run
  end
  
  private
  
  def set_prompt
    @prompt = Prompt.find(params[:id])
  end
  
  def prompt_params
    params.require(:prompt).permit(
      :title, 
      :body,
      prompt_variables_attributes: [:id, :name, :default_value, :description, :_destroy]
    )
  end
  
  def authorize_prompt_owner
    unless @prompt.user == current_user || (current_user && current_user.admin?)
      redirect_to prompts_path, alert: 'You are not authorized to perform this action.'
    end
  end
end
