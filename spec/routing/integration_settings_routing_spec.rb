require "rails_helper"

RSpec.describe IntegrationSettingsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/integration_settings").to route_to("integration_settings#index")
    end

    it "routes to #new" do
      expect(get: "/integration_settings/new").to route_to("integration_settings#new")
    end

    it "routes to #show" do
      expect(get: "/integration_settings/1").to route_to("integration_settings#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/integration_settings/1/edit").to route_to("integration_settings#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/integration_settings").to route_to("integration_settings#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/integration_settings/1").to route_to("integration_settings#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/integration_settings/1").to route_to("integration_settings#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/integration_settings/1").to route_to("integration_settings#destroy", id: "1")
    end
  end
end
