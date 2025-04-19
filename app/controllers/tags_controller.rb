class TagsController < InheritedResources::Base

  private

    def tag_params
      params.require(:tag).permit(:name, :slug, :description, :organization_id, :usage_count)
    end

end
