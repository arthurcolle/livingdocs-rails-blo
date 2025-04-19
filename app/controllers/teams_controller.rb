class TeamsController < InheritedResources::Base

  private

    def team_params
      params.require(:team).permit(:name, :slug, :description, :organization_id, :avatar, :settings, :visibility)
    end

end
