class FeatureFlagsController < InheritedResources::Base

  private

    def feature_flag_params
      params.require(:feature_flag).permit(:name, :enabled, :description)
    end

end
