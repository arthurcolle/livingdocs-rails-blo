class OrganizationsController < ApplicationInheritedResourcesController

  private

    def organization_params
      params.require(:organization).permit(:name, :slug, :description, :logo, :settings, :status)
    end

end
