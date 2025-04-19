class ApiUsagesController < InheritedResources::Base

  private

    def api_usage_params
      params.require(:api_usage).permit(:user_id, :organization_id, :agent_id, :agent_task_id, :model, :tokens_input, :tokens_output, :cost, :metadata)
    end

end
