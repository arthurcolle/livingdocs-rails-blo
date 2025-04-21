require "rails_helper"

RSpec.describe NavbarPermissionsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/navbar_permissions").to route_to("navbar_permissions#index")
    end

    it "routes to #new" do
      expect(get: "/navbar_permissions/new").to route_to("navbar_permissions#new")
    end

    it "routes to #show" do
      expect(get: "/navbar_permissions/1").to route_to("navbar_permissions#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/navbar_permissions/1/edit").to route_to("navbar_permissions#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/navbar_permissions").to route_to("navbar_permissions#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/navbar_permissions/1").to route_to("navbar_permissions#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/navbar_permissions/1").to route_to("navbar_permissions#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/navbar_permissions/1").to route_to("navbar_permissions#destroy", id: "1")
    end
  end
end
