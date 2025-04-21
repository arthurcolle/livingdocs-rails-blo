class UserSettingsController < InheritedResources::Base

  private

    def user_setting_params
      params.require(:user_setting).permit(:user_id, :key, :value)
    end

end
