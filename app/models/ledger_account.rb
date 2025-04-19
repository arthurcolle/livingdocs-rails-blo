class LedgerAccount < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :organization, optional: true

  # Associations
  has_many :ledger_entries, dependent: :restrict_with_error
  has_many :ledger_debits, dependent: :restrict_with_error
  has_many :ledger_credits, dependent: :restrict_with_error
  
  # Validations
  validates :name, presence: true
  validates :account_type, presence: true
  validates :balance, numericality: { greater_than_or_equal_to: 0 }
  validates :status, inclusion: { in: %w[active suspended closed] }
  
  # Scopes
  scope :active, -> { where(status: 'active') }
  scope :user_accounts, -> { where.not(user_id: nil) }
  scope :organization_accounts, -> { where.not(organization_id: nil) }
  scope :system_accounts, -> { where(user_id: nil, organization_id: nil) }
  
  # Callbacks
  before_validation :set_defaults
  
  # Instance methods
  def debit!(amount, description = nil, reference_type = nil, reference_id = nil)
    return false if amount <= 0
    return false if amount > balance
    
    LedgerAccount.transaction do
      # Create ledger entry
      entry = ledger_entries.create!(
        entry_type: 'debit',
        amount: amount,
        entry_date: Time.current,
        description: description,
        reference_type: reference_type,
        reference_id: reference_id,
        processed: true,
        status: 'completed'
      )
      
      # Create ledger debit
      ledger_debits.create!(
        amount: amount,
        ledger_entry: entry,
        description: description
      )
      
      # Update balance
      update!(balance: balance - amount)
      
      entry
    end
  rescue => e
    Rails.logger.error("Failed to debit account ##{id}: #{e.message}")
    false
  end
  
  def credit!(amount, description = nil, reference_type = nil, reference_id = nil)
    return false if amount <= 0
    
    LedgerAccount.transaction do
      # Create ledger entry
      entry = ledger_entries.create!(
        entry_type: 'credit',
        amount: amount,
        entry_date: Time.current,
        description: description,
        reference_type: reference_type,
        reference_id: reference_id,
        processed: true,
        status: 'completed'
      )
      
      # Create ledger credit
      ledger_credits.create!(
        amount: amount,
        ledger_entry: entry,
        description: description
      )
      
      # Update balance
      update!(balance: balance + amount)
      
      entry
    end
  rescue => e
    Rails.logger.error("Failed to credit account ##{id}: #{e.message}")
    false
  end
  
  def transfer_to!(target_account, amount, description = nil)
    return false if amount <= 0
    return false if amount > balance
    return false if target_account.nil?
    return false if target_account.id == id
    
    LedgerAccount.transaction do
      # Debit this account
      debit_entry = debit!(amount, "Transfer to #{target_account.name}: #{description}", 'LedgerAccount', target_account.id)
      return false unless debit_entry
      
      # Credit target account
      credit_entry = target_account.credit!(amount, "Transfer from #{name}: #{description}", 'LedgerAccount', id)
      
      if !credit_entry
        # Rollback if credit fails
        raise ActiveRecord::Rollback
        return false
      end
      
      [debit_entry, credit_entry]
    end
  rescue => e
    Rails.logger.error("Failed to transfer from account ##{id} to ##{target_account.id}: #{e.message}")
    false
  end
  
  # Class methods
  def self.find_or_create_for_user(user, account_type = 'api_credits', name = nil)
    name ||= "#{user.username}'s #{account_type.titleize} Account"
    
    user.transaction do
      account = user.ledger_accounts.find_by(account_type: account_type)
      return account if account.present?
      
      user.ledger_accounts.create!(
        name: name,
        account_type: account_type,
        balance: 0,
        status: 'active',
        organization_id: user.organization_id
      )
    end
  end
  
  def self.find_or_create_for_organization(organization, account_type = 'api_credits', name = nil)
    name ||= "#{organization.name}'s #{account_type.titleize} Account"
    
    organization.transaction do
      account = organization.ledger_accounts.find_by(account_type: account_type)
      return account if account.present?
      
      organization.ledger_accounts.create!(
        name: name,
        account_type: account_type,
        balance: 0,
        status: 'active',
        user_id: nil
      )
    end
  end
  
  def self.find_or_create_system_account(account_type = 'system_credits', name = nil)
    name ||= "System #{account_type.titleize} Account"
    
    account = system_accounts.find_by(account_type: account_type)
    return account if account.present?
    
    create!(
      name: name,
      account_type: account_type,
      balance: 0,
      status: 'active',
      user_id: nil,
      organization_id: nil
    )
  end
  
  private
  
  def set_defaults
    self.balance ||= 0
    self.status ||= 'active'
    self.metadata ||= {}.to_json
  end
end
