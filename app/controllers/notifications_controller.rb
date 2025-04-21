class NotificationsController < InheritedResources::Base

  private

    def notification_params
      params.require(:notification).permit(:user_id, :message, :read_at, :notification_type)
    end

end
