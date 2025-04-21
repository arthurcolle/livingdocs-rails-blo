require "rails_helper"

RSpec.describe TaskRecurrencesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/task_recurrences").to route_to("task_recurrences#index")
    end

    it "routes to #new" do
      expect(get: "/task_recurrences/new").to route_to("task_recurrences#new")
    end

    it "routes to #show" do
      expect(get: "/task_recurrences/1").to route_to("task_recurrences#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/task_recurrences/1/edit").to route_to("task_recurrences#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/task_recurrences").to route_to("task_recurrences#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/task_recurrences/1").to route_to("task_recurrences#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/task_recurrences/1").to route_to("task_recurrences#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/task_recurrences/1").to route_to("task_recurrences#destroy", id: "1")
    end
  end
end
