ActiveAdmin.register AgentTask do
  belongs_to :agent, optional: true
  actions :all, except: [:new, :edit]

  filter :agent
  filter :name
  filter :status, as: :select, collection: -> { AgentTask.pluck(:status).uniq }
  filter :created_at
  filter :updated_at

  scope :all, default: true
  scope :pending
  scope :running
  scope :completed
  scope :failed

  index do
    selectable_column
    id_column
    column :agent
    column :name
    column :status do |task|
      status_tag task.status
    end
    column :created_at
    column :updated_at
    actions
  end

  show do
    attributes_table do
      row :id
      row :agent
      row :name
      row :status do |task|
        status_tag task.status
      end
      row :created_at
      row :updated_at
      
      # Calculate task duration if completed or failed
      if resource.status == 'completed' || resource.status == 'failed'
        row :duration do |task|
          distance_of_time_in_words(task.created_at, task.updated_at)
        end
      end
      
      row :input do |task|
        pre code JSON.pretty_generate(task.input || {})
      end
      
      row :output do |task|
        pre code JSON.pretty_generate(task.output || {})
      end
      
      if resource.output && resource.output['content']
        row :content do |task|
          div class: 'result-content' do
            simple_format task.output['content']
          end
        end
      end
      
      if resource.output && resource.output['error']
        row :error do |task|
          div class: 'error-message' do
            simple_format task.output['error']
          end
        end
      end
    end
  end

  # Define custom action to re-run a task
  action_item :run_again, only: :show, if: proc { resource.status == 'completed' || resource.status == 'failed' } do
    link_to 'Run Again', run_again_admin_agent_task_path(resource), method: :post
  end
  
  member_action :run_again, method: :post do
    original_task = AgentTask.find(params[:id])
    agent = original_task.agent
    
    if agent.available?
      new_task = agent.execute(original_task.name, original_task.input)
      redirect_to admin_agent_task_path(new_task), notice: 'Task was queued successfully'
    else
      redirect_to admin_agent_task_path(original_task), alert: 'Agent is currently unavailable'
    end
  end

  controller do
    def scoped_collection
      if params[:agent_id]
        Agent.find(params[:agent_id]).agent_tasks
      else
        super
      end
    end
  end
end