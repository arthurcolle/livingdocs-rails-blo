class ApiKeysController < ApplicationInheritedResourcesController

  private

    def api_key_params
      params.require(:api_key).permit(:organization_id, :user_id, :name, :key, :scopes, :last_used_at, :expires_at, :status)
    end

end
