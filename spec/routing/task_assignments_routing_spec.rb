require "rails_helper"

RSpec.describe TaskAssignmentsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/task_assignments").to route_to("task_assignments#index")
    end

    it "routes to #new" do
      expect(get: "/task_assignments/new").to route_to("task_assignments#new")
    end

    it "routes to #show" do
      expect(get: "/task_assignments/1").to route_to("task_assignments#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/task_assignments/1/edit").to route_to("task_assignments#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/task_assignments").to route_to("task_assignments#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/task_assignments/1").to route_to("task_assignments#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/task_assignments/1").to route_to("task_assignments#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/task_assignments/1").to route_to("task_assignments#destroy", id: "1")
    end
  end
end
