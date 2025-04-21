require "rails_helper"

RSpec.describe NotificationDeliveriesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/notification_deliveries").to route_to("notification_deliveries#index")
    end

    it "routes to #new" do
      expect(get: "/notification_deliveries/new").to route_to("notification_deliveries#new")
    end

    it "routes to #show" do
      expect(get: "/notification_deliveries/1").to route_to("notification_deliveries#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/notification_deliveries/1/edit").to route_to("notification_deliveries#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/notification_deliveries").to route_to("notification_deliveries#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/notification_deliveries/1").to route_to("notification_deliveries#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/notification_deliveries/1").to route_to("notification_deliveries#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/notification_deliveries/1").to route_to("notification_deliveries#destroy", id: "1")
    end
  end
end
