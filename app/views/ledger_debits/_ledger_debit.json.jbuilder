json.extract! ledger_debit, :id, :amount, :ledger_account_id, :ledger_entry_id, :description, :created_at, :updated_at
json.url ledger_debit_url(ledger_debit, format: :json)
