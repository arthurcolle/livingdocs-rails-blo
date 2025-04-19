class LedgerAccountsController < InheritedResources::Base

  private

    def ledger_account_params
      params.require(:ledger_account).permit(:name, :account_type, :user_id, :organization_id, :balance, :status, :metadata)
    end

end
