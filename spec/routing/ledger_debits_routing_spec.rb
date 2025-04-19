require "rails_helper"

RSpec.describe LedgerDebitsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/ledger_debits").to route_to("ledger_debits#index")
    end

    it "routes to #new" do
      expect(get: "/ledger_debits/new").to route_to("ledger_debits#new")
    end

    it "routes to #show" do
      expect(get: "/ledger_debits/1").to route_to("ledger_debits#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/ledger_debits/1/edit").to route_to("ledger_debits#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/ledger_debits").to route_to("ledger_debits#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/ledger_debits/1").to route_to("ledger_debits#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/ledger_debits/1").to route_to("ledger_debits#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/ledger_debits/1").to route_to("ledger_debits#destroy", id: "1")
    end
  end
end
