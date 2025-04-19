class LedgerCredit < ApplicationRecord
  belongs_to :ledger_account
  belongs_to :ledger_entry
  
  # Validations
  validates :amount, presence: true, numericality: { greater_than: 0 }
  
  # Scopes
  scope :recent, -> { joins(:ledger_entry).order('ledger_entries.entry_date DESC') }
  
  # Callbacks
  after_create :update_account_balance
  
  private
  
  # This is a safety mechanism in case balance isn't updated directly
  def update_account_balance
    # Skip if already handled by the transaction that created this
    return if ledger_entry.processed?
    
    ledger_account.update!(balance: ledger_account.balance + amount)
    ledger_entry.update!(processed: true)
  end
end
