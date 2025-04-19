class UpdateApiKeyReferences < ActiveRecord::Migration[8.0]
  def change
    change_column_null :api_keys, :organization_id, true
    change_column_null :api_keys, :user_id, true
  end
end
