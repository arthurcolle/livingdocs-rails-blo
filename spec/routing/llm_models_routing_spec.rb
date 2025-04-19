require "rails_helper"

RSpec.describe LlmModelsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/llm_models").to route_to("llm_models#index")
    end

    it "routes to #new" do
      expect(get: "/llm_models/new").to route_to("llm_models#new")
    end

    it "routes to #show" do
      expect(get: "/llm_models/1").to route_to("llm_models#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/llm_models/1/edit").to route_to("llm_models#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/llm_models").to route_to("llm_models#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/llm_models/1").to route_to("llm_models#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/llm_models/1").to route_to("llm_models#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/llm_models/1").to route_to("llm_models#destroy", id: "1")
    end
  end
end
