class IntegrationSettingsController < InheritedResources::Base

  private

    def integration_setting_params
      params.require(:integration_setting).permit(:integration_id, :key, :value)
    end

end
