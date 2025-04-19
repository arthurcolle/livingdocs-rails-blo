require "rails_helper"

RSpec.describe LedgerEntriesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/ledger_entries").to route_to("ledger_entries#index")
    end

    it "routes to #new" do
      expect(get: "/ledger_entries/new").to route_to("ledger_entries#new")
    end

    it "routes to #show" do
      expect(get: "/ledger_entries/1").to route_to("ledger_entries#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/ledger_entries/1/edit").to route_to("ledger_entries#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/ledger_entries").to route_to("ledger_entries#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/ledger_entries/1").to route_to("ledger_entries#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/ledger_entries/1").to route_to("ledger_entries#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/ledger_entries/1").to route_to("ledger_entries#destroy", id: "1")
    end
  end
end
