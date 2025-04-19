class AddSystemPromptToAgents < ActiveRecord::Migration[8.0]
  def change
    add_column :agents, :system_prompt, :text
  end
end
