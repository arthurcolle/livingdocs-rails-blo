require "rails_helper"

RSpec.describe LedgerCreditsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/ledger_credits").to route_to("ledger_credits#index")
    end

    it "routes to #new" do
      expect(get: "/ledger_credits/new").to route_to("ledger_credits#new")
    end

    it "routes to #show" do
      expect(get: "/ledger_credits/1").to route_to("ledger_credits#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/ledger_credits/1/edit").to route_to("ledger_credits#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/ledger_credits").to route_to("ledger_credits#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/ledger_credits/1").to route_to("ledger_credits#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/ledger_credits/1").to route_to("ledger_credits#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/ledger_credits/1").to route_to("ledger_credits#destroy", id: "1")
    end
  end
end
