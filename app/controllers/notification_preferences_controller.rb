class NotificationPreferencesController < InheritedResources::Base

  private

    def notification_preference_params
      params.require(:notification_preference).permit(:user_id, :notification_type, :enabled, :channel)
    end

end
