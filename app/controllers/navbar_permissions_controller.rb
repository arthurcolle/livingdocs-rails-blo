class NavbarPermissionsController < InheritedResources::Base

  private

    def navbar_permission_params
      params.require(:navbar_permission).permit(:navbar_item_id, :role, :allowed)
    end

end
