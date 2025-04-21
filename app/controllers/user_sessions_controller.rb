class UserSessionsController < InheritedResources::Base

  private

    def user_session_params
      params.require(:user_session).permit(:user_id, :session_token, :device, :last_seen_at)
    end

end
