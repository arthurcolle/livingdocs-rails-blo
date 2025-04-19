json.extract! ledger_credit, :id, :amount, :ledger_account_id, :ledger_entry_id, :description, :created_at, :updated_at
json.url ledger_credit_url(ledger_credit, format: :json)
