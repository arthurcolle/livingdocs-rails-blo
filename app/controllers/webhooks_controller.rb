class WebhooksController < InheritedResources::Base

  private

    def webhook_params
      params.require(:webhook).permit(:url, :event, :active, :secret)
    end

end
