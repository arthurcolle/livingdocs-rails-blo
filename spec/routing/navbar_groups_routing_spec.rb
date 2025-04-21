require "rails_helper"

RSpec.describe NavbarGroupsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/navbar_groups").to route_to("navbar_groups#index")
    end

    it "routes to #new" do
      expect(get: "/navbar_groups/new").to route_to("navbar_groups#new")
    end

    it "routes to #show" do
      expect(get: "/navbar_groups/1").to route_to("navbar_groups#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/navbar_groups/1/edit").to route_to("navbar_groups#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/navbar_groups").to route_to("navbar_groups#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/navbar_groups/1").to route_to("navbar_groups#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/navbar_groups/1").to route_to("navbar_groups#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/navbar_groups/1").to route_to("navbar_groups#destroy", id: "1")
    end
  end
end
