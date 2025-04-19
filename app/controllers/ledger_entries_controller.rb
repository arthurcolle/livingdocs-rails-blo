class LedgerEntriesController < InheritedResources::Base

  private

    def ledger_entry_params
      params.require(:ledger_entry).permit(:entry_type, :amount, :entry_date, :ledger_account_id, :description, :reference_type, :reference_id, :processed, :status, :metadata)
    end

end
