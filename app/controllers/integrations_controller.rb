class IntegrationsController < InheritedResources::Base

  private

    def integration_params
      params.require(:integration).permit(:name, :provider, :active, :settings)
    end

end
