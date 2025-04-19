module Searchable
  extend ActiveSupport::Concern

  included do
    # Define which attributes are searchable by default
    class_attribute :searchable_attributes, default: []
    
    # Enable scopes for filtering
    scope :search_by_term, ->(term) {
      return all if term.blank?
      
      # Create conditions for each searchable attribute that exists in the table
      valid_attributes = searchable_attributes.select { |attr| column_names.include?(attr.to_s) }
      
      if valid_attributes.empty?
        # If no valid attributes, return all
        all
      else
        # Create conditions for each valid searchable attribute
        conditions = valid_attributes.map do |attr|
          table[attr].matches("%#{term}%")
        end
        
        # Combine with OR
        where(conditions.reduce(:or))
      end
    }

    # For date ranges
    scope :created_after, ->(date) { where("#{table_name}.created_at >= ?", date) if date.present? }
    scope :created_before, ->(date) { where("#{table_name}.created_at <= ?", date) if date.present? }
    
    # For organization filtering (if applicable)
    scope :by_organization, ->(org_id) { 
      where(organization_id: org_id) if org_id.present? && column_names.include?('organization_id')
    }
    
    # For status filtering (if applicable)
    scope :by_status, ->(status) {
      where(status: status) if status.present? && column_names.include?('status')
    }
  end

  class_methods do
    # Define searchable attributes for a model
    def searchable_on(*attrs)
      self.searchable_attributes = attrs.map(&:to_s)
    end
  end
end