class LedgerEntry < ApplicationRecord
  belongs_to :ledger_account
  
  # Associations
  has_one :ledger_debit, dependent: :destroy
  has_one :ledger_credit, dependent: :destroy
  
  # Validations
  validates :entry_type, presence: true, inclusion: { in: %w[debit credit] }
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :entry_date, presence: true
  validates :status, inclusion: { in: %w[pending processing completed failed] }
  
  # Scopes
  scope :debits, -> { where(entry_type: 'debit') }
  scope :credits, -> { where(entry_type: 'credit') }
  scope :completed, -> { where(status: 'completed') }
  scope :pending, -> { where(status: 'pending') }
  scope :failed, -> { where(status: 'failed') }
  scope :recent, -> { order(entry_date: :desc) }
  
  # Callbacks
  before_validation :set_defaults
  
  private
  
  def set_defaults
    self.entry_date ||= Time.current
    self.processed ||= false
    self.status ||= 'pending'
    self.metadata ||= {}.to_json
  end
end
