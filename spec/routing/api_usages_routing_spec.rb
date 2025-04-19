require "rails_helper"

RSpec.describe ApiUsagesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/api_usages").to route_to("api_usages#index")
    end

    it "routes to #new" do
      expect(get: "/api_usages/new").to route_to("api_usages#new")
    end

    it "routes to #show" do
      expect(get: "/api_usages/1").to route_to("api_usages#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/api_usages/1/edit").to route_to("api_usages#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/api_usages").to route_to("api_usages#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/api_usages/1").to route_to("api_usages#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/api_usages/1").to route_to("api_usages#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/api_usages/1").to route_to("api_usages#destroy", id: "1")
    end
  end
end
