class AddProviderFieldsToOrganizations < ActiveRecord::Migration[8.0]
  def change
    add_column :organizations, :provider_type, :string
    add_column :organizations, :api_base_url, :string
    add_column :organizations, :api_version, :string
    add_column :organizations, :provider_settings, :text
  end
end
