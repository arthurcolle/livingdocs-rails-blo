class Agent < ApplicationRecord
  include Searchable
  
  belongs_to :user
  has_many :agent_tasks, dependent: :destroy
  has_many :api_usages, dependent: :nullify

  validates :name, presence: true
  validates :status, inclusion: { in: %w[idle running paused error] }
  
  searchable_on :name, :description, :status, :system_prompt

  # Default values
  after_initialize :set_defaults, if: :new_record?

  # Status constants
  IDLE = "idle".freeze
  RUNNING = "running".freeze
  PAUSED = "paused".freeze
  ERROR = "error".freeze

  # Execute a task with the agent
  def execute(task_name, input = {})
    # Create a new task
    task = agent_tasks.create!(name: task_name, input: input, status: "pending")

    # Queue task execution
    AgentTaskWorker.perform_async(task.id)

    # Return the task
    task
  end

  # Check if agent is available to run tasks
  def available?
    status == IDLE || status == PAUSED
  end

  # Update agent status
  def update_status(new_status)
    update(status: new_status)
  end

  private

  def set_defaults
    self.status ||= IDLE
    self.configuration ||= default_configuration
    self.capabilities ||= default_capabilities
  end

  def default_configuration
    {
      max_tokens: 2000,
      temperature: 0.7,
      timeout: 60,
      model: "gpt-4"
    }
  end

  def default_capabilities
    {
      tools: [],
      memory: true,
      internet_access: false,
      file_access: false
    }
  end
end
