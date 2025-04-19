class PromptVariable < ApplicationRecord
  belongs_to :prompt
  
  validates :name, presence: true, format: { with: /\A[a-zA-Z0-9_]+\z/, message: "only allows letters, numbers and underscores" }
  validates :name, uniqueness: { scope: :prompt_id, message: "must be unique within a prompt" }
  
  # Optional description for the variable
  validates :description, length: { maximum: 255 }
end