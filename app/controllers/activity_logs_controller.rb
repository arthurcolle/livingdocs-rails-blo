class ActivityLogsController < InheritedResources::Base

  private

    def activity_log_params
      params.require(:activity_log).permit(:action, :actor_type, :actor_id, :target_type, :target_id, :metadata, :organization_id, :user_id)
    end

end
