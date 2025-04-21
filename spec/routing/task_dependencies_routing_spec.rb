require "rails_helper"

RSpec.describe TaskDependenciesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/task_dependencies").to route_to("task_dependencies#index")
    end

    it "routes to #new" do
      expect(get: "/task_dependencies/new").to route_to("task_dependencies#new")
    end

    it "routes to #show" do
      expect(get: "/task_dependencies/1").to route_to("task_dependencies#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/task_dependencies/1/edit").to route_to("task_dependencies#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/task_dependencies").to route_to("task_dependencies#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/task_dependencies/1").to route_to("task_dependencies#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/task_dependencies/1").to route_to("task_dependencies#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/task_dependencies/1").to route_to("task_dependencies#destroy", id: "1")
    end
  end
end
