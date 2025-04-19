class ProjectsController < InheritedResources::Base

  private

    def project_params
      params.require(:project).permit(:name, :slug, :description, :team_id, :organization_id, :status, :start_date, :end_date, :priority)
    end

end
