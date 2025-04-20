class Prompt < ApplicationRecord
  include Searchable
  
  belongs_to :user
  has_many :prompt_variables, dependent: :destroy
  accepts_nested_attributes_for :prompt_variables, allow_destroy: true, reject_if: :all_blank
  
  # Semantic search fields
  semantic_text_fields :title, :body

  validates :title, presence: true, length: { minimum: 3, maximum: 100 }
  validates :body, presence: true
  
  searchable_on :title, :body

  scope :recent, -> { order(created_at: :desc) }
  
  # Render the prompt with variable substitution.
  # Accepts a hash of variable values (symbol or string keys).
  # Any variable not provided will use its default_value or a placeholder.
  def render_with_variables(variable_values = {})
    rendered = body.dup

    # Use a regex to match all {{variable}} patterns, including dashes/underscores.
    rendered.gsub(/\{\{([a-zA-Z0-9_\-]+)\}\}/) do |_|
      var_name = Regexp.last_match(1)
      var_obj = prompt_variables.find { |v| v.name == var_name }
      value = variable_values[var_name.to_sym] || variable_values[var_name.to_s] || var_obj&.default_value || "[#{var_name}]"
      value.to_s
    end
  end

  # Extract variables from the prompt body.
  # Supports variable names with letters, numbers, underscores, and dashes.
  def extract_variables
    variable_names = body.scan(/\{\{([a-zA-Z0-9_\-]+)\}\}/).flatten.uniq
    existing_var_names = prompt_variables.map(&:name)

    # Add new variables found in the template
    variable_names.each do |name|
      unless existing_var_names.include?(name)
        prompt_variables.build(name: name)
      end
    end

    # Mark variables for destruction if they're no longer in the template
    prompt_variables.each do |var|
      var.mark_for_destruction unless variable_names.include?(var.name)
    end
  end
end
