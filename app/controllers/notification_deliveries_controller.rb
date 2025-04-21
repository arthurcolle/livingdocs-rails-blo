class NotificationDeliveriesController < InheritedResources::Base

  private

    def notification_delivery_params
      params.require(:notification_delivery).permit(:notification_id, :channel, :delivered_at, :status)
    end

end
