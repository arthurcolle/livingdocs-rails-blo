json.extract! ledger_account, :id, :name, :account_type, :user_id, :organization_id, :balance, :status, :metadata, :created_at, :updated_at
json.url ledger_account_url(ledger_account, format: :json)
