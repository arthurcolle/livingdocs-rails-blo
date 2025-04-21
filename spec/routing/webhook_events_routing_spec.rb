require "rails_helper"

RSpec.describe WebhookEventsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/webhook_events").to route_to("webhook_events#index")
    end

    it "routes to #new" do
      expect(get: "/webhook_events/new").to route_to("webhook_events#new")
    end

    it "routes to #show" do
      expect(get: "/webhook_events/1").to route_to("webhook_events#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/webhook_events/1/edit").to route_to("webhook_events#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/webhook_events").to route_to("webhook_events#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/webhook_events/1").to route_to("webhook_events#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/webhook_events/1").to route_to("webhook_events#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/webhook_events/1").to route_to("webhook_events#destroy", id: "1")
    end
  end
end
