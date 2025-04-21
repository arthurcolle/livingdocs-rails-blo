class NavbarGroupsController < InheritedResources::Base

  private

    def navbar_group_params
      params.require(:navbar_group).permit(:name, :position)
    end

end
