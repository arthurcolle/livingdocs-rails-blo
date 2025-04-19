class ApplicationRecord < ActiveRecord::Base
  include SemanticSearchable
  primary_abstract_class
end
