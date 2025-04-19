class LedgerCreditsController < InheritedResources::Base

  private

    def ledger_credit_params
      params.require(:ledger_credit).permit(:amount, :ledger_account_id, :ledger_entry_id, :description)
    end

end
