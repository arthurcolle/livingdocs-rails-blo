class ApiUsage < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :organization, optional: true
  belongs_to :agent, optional: true
  belongs_to :agent_task, optional: true
  
  # Validations
  validates :model, presence: true
  validates :tokens_input, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :tokens_output, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :cost, numericality: { greater_than_or_equal_to: 0 }
  
  # Scopes
  scope :recent, -> { order(created_at: :desc) }
  scope :by_model, ->(model) { where(model: model) }
  scope :by_user, ->(user_id) { where(user_id: user_id) }
  scope :by_organization, ->(org_id) { where(organization_id: org_id) }
  scope :by_agent, ->(agent_id) { where(agent_id: agent_id) }
  
  # Callbacks
  after_create :debit_user_account
  before_validation :calculate_cost
  before_validation :set_defaults
  
  # Class methods
  def self.record_usage(attributes = {})
    usage = new(attributes)
    usage.save!
    usage
  end
  
  # We'll move to using the LlmModel pricing instead of hardcoded values
  # This is kept for backward compatibility and default fallbacks
  MODEL_COSTS = {
    # OpenAI models
    'gpt-3.5-turbo' => { input: 0.0000015, output: 0.000002 },
    'gpt-4' => { input: 0.00003, output: 0.00006 },
    'gpt-4-turbo' => { input: 0.00001, output: 0.00003 },
    'gpt-4o' => { input: 0.00001, output: 0.00003 },
    'gpt-4.1' => { input: 0.002, output: 0.008, cached_input: 0.0005, blended: 0.00184 },
    'gpt-4.1-mini' => { input: 0.0004, output: 0.0016, cached_input: 0.0001, blended: 0.00042 },
    'gpt-4.1-nano' => { input: 0.0001, output: 0.0004, cached_input: 0.000025, blended: 0.00012 },
    
    # Anthropic models
    'claude-3-haiku' => { input: 0.00000025, output: 0.00000125 },
    'claude-3-sonnet' => { input: 0.000003, output: 0.000015 },
    'claude-3-opus' => { input: 0.000015, output: 0.000075 },
    
    # Mistral models
    'mistral-small' => { input: 0.0000015, output: 0.0000020 },
    'mistral-medium' => { input: 0.000006, output: 0.000018 },
    'mistral-large' => { input: 0.000013, output: 0.000038 }
  }.freeze
  
  DEFAULT_COSTS = { input: 0.000005, output: 0.00001 }.freeze
  
  private
  
  def calculate_cost
    return if cost.present? && cost > 0
    
    # Try to find the model in the database first
    llm_model = LlmModel.find_by_name_or_slug(model)
    
    if llm_model && llm_model.input_price_per_token.present? && llm_model.output_price_per_token.present?
      # Use pricing from the database
      input_cost = tokens_input * llm_model.input_price_per_token
      output_cost = tokens_output * llm_model.output_price_per_token
    else
      # Fall back to hardcoded values
      costs = MODEL_COSTS[model] || DEFAULT_COSTS
      input_cost = tokens_input * costs[:input]
      output_cost = tokens_output * costs[:output]
    end
    
    self.cost = input_cost + output_cost
  end
  
  def set_defaults
    self.tokens_input ||= 0
    self.tokens_output ||= 0
    self.cost ||= 0
    self.metadata ||= {}.to_json
  end
  
  def debit_user_account
    return unless cost.positive?
    return unless user.present? || organization.present?
    
    # First try to debit user account if present
    if user.present?
      account = LedgerAccount.find_or_create_for_user(user)
      success = account.debit!(cost, "API usage: #{model}", 'ApiUsage', id)
      return if success
    end
    
    # Fall back to organization account if user account debit failed or user not present
    if organization.present?
      account = LedgerAccount.find_or_create_for_organization(organization)
      account.debit!(cost, "API usage: #{model}", 'ApiUsage', id)
    end
  end
end
