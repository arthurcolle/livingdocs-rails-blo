class AnnouncementsController < InheritedResources::Base

  private

    def announcement_params
      params.require(:announcement).permit(:title, :body, :starts_at, :ends_at, :target_audience)
    end

end
