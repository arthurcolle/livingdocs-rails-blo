class NavbarItemsController < InheritedResources::Base

  private

    def navbar_item_params
      params.require(:navbar_item).permit(:name, :url, :position, :icon, :visible)
    end

end
