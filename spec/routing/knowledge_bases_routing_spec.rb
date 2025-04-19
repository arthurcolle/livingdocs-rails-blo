require "rails_helper"

RSpec.describe KnowledgeBasesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/knowledge_bases").to route_to("knowledge_bases#index")
    end

    it "routes to #new" do
      expect(get: "/knowledge_bases/new").to route_to("knowledge_bases#new")
    end

    it "routes to #show" do
      expect(get: "/knowledge_bases/1").to route_to("knowledge_bases#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/knowledge_bases/1/edit").to route_to("knowledge_bases#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/knowledge_bases").to route_to("knowledge_bases#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/knowledge_bases/1").to route_to("knowledge_bases#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/knowledge_bases/1").to route_to("knowledge_bases#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/knowledge_bases/1").to route_to("knowledge_bases#destroy", id: "1")
    end
  end
end
