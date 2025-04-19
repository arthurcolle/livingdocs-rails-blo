class TimelineEventsController < InheritedResources::Base

  private

    def timeline_event_params
      params.require(:timeline_event).permit(:title, :description, :event_type, :object_type, :object_id, :user_id, :happened_at, :metadata)
    end

end
