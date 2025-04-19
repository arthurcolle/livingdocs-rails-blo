module InheritedResourcesFix
  extend ActiveSupport::Concern
  
  # Override the collection method to ensure it doesn't call .all on nil
  def collection
    get_collection_ivar || begin
      c = end_of_association_chain || self.controller_name.classify.constantize
      set_collection_ivar(c.respond_to?(:scoped) ? c.scoped : c.all)
    end
  rescue => e
    Rails.logger.error "Error in inherited_resources collection method: #{e.message}"
    model_class = if self.controller_name == "knowledge_bases"
      KnowledgeBase
    else
      self.controller_name.classify.constantize
    end
    set_collection_ivar(model_class.all)
  end
end
