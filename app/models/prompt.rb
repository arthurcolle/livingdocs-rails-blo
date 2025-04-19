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
  
  # Render the prompt with variable substitution
  def render_with_variables(variable_values = {})
    rendered = body.dup
    
    # Process each variable
    prompt_variables.each do |var|
      placeholder = "{{#{var.name}}}"
      value = variable_values[var.name.to_sym] || var.default_value || "[#{var.name}]"
      rendered.gsub!(placeholder, value.to_s)
    end
    
    rendered
  end
  
  # Extract variables from the prompt body
  def extract_variables
    variable_names = body.scan(/\{\{([\w\d_]+)\}\}/).flatten.uniq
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
