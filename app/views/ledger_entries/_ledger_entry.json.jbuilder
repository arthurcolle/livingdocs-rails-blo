json.extract! ledger_entry, :id, :entry_type, :amount, :entry_date, :ledger_account_id, :description, :reference_type, :reference_id, :processed, :status, :metadata, :created_at, :updated_at
json.url ledger_entry_url(ledger_entry, format: :json)
