module SemanticSearchable
  extend ActiveSupport::Concern

  included do
    has_one :semantic_document, as: :document, dependent: :destroy
    after_commit :index_semantic_document
  end

  class_methods do
    # Define which fields to use for semantic indexing
    def semantic_text_fields(*fields)
      @semantic_text_fields = fields.map(&:to_s)
    end

    def get_semantic_text_fields
      @semantic_text_fields || []
    end
  end

  private

  def index_semantic_document
    fields = self.class.get_semantic_text_fields
    return if fields.empty?
    # concatenate text fields
    text = fields.map { |f| self.public_send(f).to_s }.join(" ")
    vector = SemanticSearchService.new.embed_text(text)
    if semantic_document
      semantic_document.update(vector: vector)
    else
      create_semantic_document(vector: vector)
    end
  rescue => e
    Rails.logger.error "Semantic index error for #{self.class.name}##{id}: #{e.message}"
  end
end