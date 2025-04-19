class AgentTask < ApplicationRecord
  include StructuredOutput

  belongs_to :agent
  has_many :api_usages, dependent: :nullify

  validates :name, presence: true
  validates :status, inclusion: { in: %w[pending running completed failed] }

  # Status constants
  PENDING = "pending".freeze
  RUNNING = "running".freeze
  COMPLETED = "completed".freeze
  FAILED = "failed".freeze

  # Define structured output schemas
  structured_output :summary, {
    fields: {
      title: { type: :string, required: true },
      content: { type: :string, required: true },
      keywords: { type: :array, of: :string }
    },
    description: "A text summarization result"
  }

  structured_output :analysis, {
    fields: {
      sentiment: { type: :string, enum: [ "positive", "neutral", "negative" ], required: true },
      score: { type: :number, min: -1.0, max: 1.0, required: true },
      entities: { type: :array, of: :object, properties: {
        name: { type: :string, required: true },
        type: { type: :string, required: true }
      } }
    },
    description: "A text analysis result"
  }

  structured_output :error, {
    fields: {
      message: { type: :string, required: true },
      code: { type: :string },
      stack_trace: { type: :array, of: :string }
    },
    description: "Error information"
  }

  # Start the task
  def start
    update(status: RUNNING)
  end

  # Complete the task with a specific output type
  def complete_with(output_type, data)
    if available_output_types.include?(output_type.to_sym)
      self.send("#{output_type}=", data)
      update(status: COMPLETED)
    else
      fail("Unknown output type: #{output_type}")
    end
  end

  # Complete the task
  def complete(result)
    update(status: COMPLETED, output: result.to_json)
  end

  # Mark the task as failed
  def fail(error_message)
    self.error = {
      message: error_message,
      code: "TASK_FAILED"
    }
    update(status: FAILED)
  end

  # Get all outputs
  def all_outputs
    serialized_output = self.output || "{}"
    JSON.parse(serialized_output) rescue {}
  end

  # Get schema details for API responses
  def schema_details
    result = {}
    available_output_types.each do |type|
      result[type] = schema_for(type)
    end
    result
  end

  # Override as_json to include structured output data
  def as_json(options = {})
    json = super(options)

    # Add parsed outputs if requested
    if json["output"].present?
      begin
        outputs = JSON.parse(json["output"]) rescue {}
        json["structured_output"] = outputs
      rescue => e
        # Handle parsing errors
        json["structured_output"] = {}
      end
    end

    json
  end
end
