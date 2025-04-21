class AuditLogsController < InheritedResources::Base

  private

    def audit_log_params
      params.require(:audit_log).permit(:user_id, :action, :auditable_type, :auditable_id, :details, :created_at)
    end

end
