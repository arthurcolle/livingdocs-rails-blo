require "rails_helper"

RSpec.describe TimelineEventsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/timeline_events").to route_to("timeline_events#index")
    end

    it "routes to #new" do
      expect(get: "/timeline_events/new").to route_to("timeline_events#new")
    end

    it "routes to #show" do
      expect(get: "/timeline_events/1").to route_to("timeline_events#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/timeline_events/1/edit").to route_to("timeline_events#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/timeline_events").to route_to("timeline_events#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/timeline_events/1").to route_to("timeline_events#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/timeline_events/1").to route_to("timeline_events#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/timeline_events/1").to route_to("timeline_events#destroy", id: "1")
    end
  end
end
