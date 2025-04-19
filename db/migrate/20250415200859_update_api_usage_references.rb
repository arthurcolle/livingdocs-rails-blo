class UpdateApiUsageReferences < ActiveRecord::Migration[8.0]
  def change
    change_column_null :api_usages, :user_id, true
    change_column_null :api_usages, :organization_id, true
    change_column_null :api_usages, :agent_id, true
    change_column_null :api_usages, :agent_task_id, true
  end
end
