class LedgerDebitsController < InheritedResources::Base

  private

    def ledger_debit_params
      params.require(:ledger_debit).permit(:amount, :ledger_account_id, :ledger_entry_id, :description)
    end

end
