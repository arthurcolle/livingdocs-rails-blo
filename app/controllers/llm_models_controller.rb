class LlmModelsController < InheritedResources::Base

  private

    def llm_model_params
      params.require(:llm_model).permit(:name, :slug, :organization_id, :model_type, :context_window, :max_tokens_input, :max_tokens_output, :input_price_per_token, :output_price_per_token, :capabilities, :settings, :status)
    end

end
