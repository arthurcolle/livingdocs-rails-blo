class WebhookEventsController < InheritedResources::Base

  private

    def webhook_event_params
      params.require(:webhook_event).permit(:webhook_id, :payload, :delivered_at, :status)
    end

end
