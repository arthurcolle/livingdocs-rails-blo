ActiveAdmin.register Agent do
  permit_params :name, :description, :status, :user_id, configuration: [:max_tokens, :temperature, :timeout, :model], capabilities: [:memory, :internet_access, :file_access, tools: []]

  filter :name
  filter :status, as: :select, collection: -> { Agent.pluck(:status).uniq }
  filter :user
  filter :created_at
  filter :updated_at

  index do
    selectable_column
    id_column
    column :name
    column :status do |agent|
      status_tag agent.status
    end
    column :user
    column :created_at
    column :updated_at
    actions
  end

  show do
    attributes_table do
      row :id
      row :name
      row :description
      row :status
      row :user
      row :configuration do |agent|
        if agent.configuration.present?
          table_for agent.configuration do
            column :setting do |k, v|
              k
            end
            column :value do |k, v|
              v
            end
          end
        else
          "Default configuration"
        end
      end
      row :capabilities do |agent|
        if agent.capabilities.present?
          ul do
            if agent.capabilities['memory'].present?
              li "Memory: #{agent.capabilities['memory'] ? 'Enabled' : 'Disabled'}"
            end
            if agent.capabilities['internet_access'].present?
              li "Internet Access: #{agent.capabilities['internet_access'] ? 'Enabled' : 'Disabled'}"
            end
            if agent.capabilities['file_access'].present?
              li "File Access: #{agent.capabilities['file_access'] ? 'Enabled' : 'Disabled'}"
            end
            if agent.capabilities['tools'].present?
              li "Tools: #{agent.capabilities['tools'].join(', ')}"
            end
          end
        else
          "No special capabilities"
        end
      end
      row :created_at
      row :updated_at
    end

    panel "Tasks" do
      paginated_collection(agent.agent_tasks.order(created_at: :desc).page(params[:tasks_page]).per(10), param_name: 'tasks_page') do
        table_for collection do
          column :id
          column :name
          column :status do |task|
            status_tag task.status
          end
          column :created_at
          column :updated_at
          column :actions do |task|
            links = []
            links << link_to("View", admin_agent_task_path(task))
            links << link_to("Delete", admin_agent_task_path(task), method: :delete, data: { confirm: 'Are you sure?' })
            links.join(' | ').html_safe
          end
        end
      end
    end
  end

  form do |f|
    f.inputs do
      f.input :user
      f.input :name
      f.input :description, as: :text
      f.input :status, as: :select, collection: %w[idle running paused error]
      
      f.inputs "Configuration", for: [:configuration, f.object.configuration || {}] do |cf|
        cf.input :model, as: :select, collection: [
          ['GPT-3.5 Turbo', 'gpt-3.5-turbo'],
          ['GPT-4', 'gpt-4'],
          ['Claude-3 Sonnet', 'claude-3-sonnet'],
          ['Claude-3 Opus', 'claude-3-opus']
        ]
        cf.input :max_tokens, as: :number
        cf.input :temperature, as: :range, in: 0..2, step: 0.1
        cf.input :timeout, as: :number
      end
      
      f.inputs "Capabilities", for: [:capabilities, f.object.capabilities || {}] do |cf|
        cf.input :memory, as: :boolean
        cf.input :internet_access, as: :boolean
        cf.input :file_access, as: :boolean
        cf.input :tools, as: :check_boxes, collection: [
          'search', 'calculator', 'code_interpreter', 'image_generator', 'text_analyzer'
        ]
      end
    end
    f.actions
  end

  controller do
    def find_resource
      Agent.find(params[:id])
    end
  end
end