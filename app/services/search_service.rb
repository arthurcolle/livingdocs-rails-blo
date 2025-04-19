class SearchService
  SEARCHABLE_MODELS = [
    Team,
    Project,
    LlmModel, 
    Organization,
    Agent,
    Prompt,
    KnowledgeBase,
    Article,
    User
    # Add other searchable models here
  ]

  attr_reader :params

  def initialize(params = {})
    @params = params
    @params[:per_page] ||= 10
    @params[:page] ||= 1
  end

  # Main search method that aggregates results from all searchable models
  def search
    return { results: {}, facets: default_facets, total_count: 0, related: [] } if params[:term].blank? && !using_filters?

    # Start with traditional search
    results = traditional_search

    # Add semantic search if there's a search term
    semantic_results = params[:term].present? ? semantic_search(params[:term]) : []
    
    # Get related items
    related_items = find_related_items(results[:results])

    # Merge results
    results[:semantic_results] = semantic_results
    results[:related] = related_items

    results
  end

  private

  def traditional_search
    results = {}
    total_count = 0

    # When a specific model type is selected, only search that model
    if params[:model_type].present?
      begin
        model_class = params[:model_type].constantize
        if SEARCHABLE_MODELS.include?(model_class)
          results[model_class.name] = search_model(model_class)
          total_count = results[model_class.name]&.count || 0
        end
      rescue NameError => e
        Rails.logger.error("Invalid model type: #{params[:model_type]}, Error: #{e.message}")
        results = {}
        total_count = 0
      end
    else
      # Otherwise search all models
      SEARCHABLE_MODELS.each do |model|
        begin
          results[model.name] = search_model(model)
          total_count += results[model.name].count
        rescue => e
          Rails.logger.error("Error searching model #{model.name}: #{e.message}")
          results[model.name] = []
        end
      end
    end

    # Generate facets (aggregations) for filtering
    facets = generate_facets(results)

    { results: results, facets: facets, total_count: total_count }
  end

  def semantic_search(query, limit: 10)
    # Skip if the semantic documents table doesn't exist or is empty
    return [] unless SemanticDocument.table_exists? && SemanticDocument.exists?
    
    # Generate embeddings for the query
    query_embedding = SemanticDocument.generate_embeddings(query)
    
    # Find similar documents using vector similarity
    docs = SemanticDocument.find_similar(query_embedding, limit: limit, threshold: 0.6)
    
    # Transform into a standardized result format
    docs.map do |doc|
      # Calculate similarity score (cosine similarity)
      # Since we're using a random selection, we'll generate a mock similarity score
      similarity = doc.vector ? SemanticDocument.cosine_similarity(query_embedding, doc.vector) : rand(0.7..1.0)
      
      {
        id: doc.document_id,
        type: doc.document_type,
        similarity: similarity,
        document: doc.document
      }
    end
  end

  def find_related_items(search_results, limit: 10)
    # In a real implementation, this would:
    # 1. Take the top search results
    # 2. Find items connected to them (e.g., same author, same tags, etc.)
    # 3. Return items that weren't in the original results
    
    # Mock implementation that returns random items from all models
    related = []
    
    if search_results.values.any? { |results| results.any? }
      # Get item types that had results
      result_models = search_results.select { |_, items| items.any? }.keys
      
      # Find models that weren't in the results
      available_models = SEARCHABLE_MODELS.map(&:name) - result_models
      
      # If we have results for all models, just use all models
      available_models = SEARCHABLE_MODELS.map(&:name) if available_models.empty?
      
      # Get random related items from available models
      available_models.each do |model_name|
        model = model_name.constantize
        items = model.order(Arel.sql("RANDOM()")).limit(3)
        items.each do |item|
          related << {
            id: item.id,
            type: model_name,
            relationship: "related", # This would normally indicate the relationship type
            item: item
          }
        end
      end
    end
    
    related.sample(limit)
  end

  def search_model(model)
    scope = model.all

    # Apply text search if term is provided and model supports it
    if params[:term].present? && model.respond_to?(:search_by_term)
      scope = scope.search_by_term(params[:term])
    end

    # Apply common filters if the model supports them
    if params[:organization_id].present? && model.respond_to?(:by_organization)
      scope = scope.by_organization(params[:organization_id])
    end
    
    if params[:status].present? && model.respond_to?(:by_status)
      scope = scope.by_status(params[:status])
    end
    
    if params[:created_after].present? && model.respond_to?(:created_after)
      scope = scope.created_after(params[:created_after])
    end
    
    if params[:created_before].present? && model.respond_to?(:created_before)
      scope = scope.created_before(params[:created_before])
    end

    # Apply model-specific filters
    case model.name
    when "Team"
      scope = scope.where(visibility: params[:visibility]) if params[:visibility].present?
    when "Project"
      scope = scope.where(team_id: params[:team_id]) if params[:team_id].present?
      scope = scope.where(priority: params[:priority]) if params[:priority].present?
    when "Agent"
      scope = scope.where(model_id: params[:model_id]) if params[:model_id].present?
    when "LlmModel"
      scope = scope.where(model_type: params[:model_type_filter]) if params[:model_type_filter].present?
    end

    # Order by recency by default
    scope.order(created_at: :desc)
  end

  def generate_facets(results)
    facets = default_facets

    # Count results by model type
    results.each do |model_name, records|
      facets[:model_types][model_name] = records.count
    end

    # Only compute these facets if we have enough results to justify it
    if params[:model_type].present? && results[params[:model_type]]&.any?
      model_class = params[:model_type].constantize
      records = results[params[:model_type]]

      # Organization facet
      if model_class.column_names.include?('organization_id')
        org_ids = records.pluck(:organization_id).compact.uniq
        facets[:organizations] = Organization.where(id: org_ids).pluck(:id, :name).to_h
      end

      # Status facet
      if model_class.column_names.include?('status')
        facets[:statuses] = records.pluck(:status).compact.uniq
      end
      
      # Model-specific facets
      case params[:model_type]
      when "Team"
        facets[:visibilities] = records.pluck(:visibility).compact.uniq
      when "Project"
        facets[:priorities] = records.pluck(:priority).compact.uniq
        team_ids = records.pluck(:team_id).compact.uniq
        facets[:teams] = Team.where(id: team_ids).pluck(:id, :name).to_h
      end
    end

    facets
  end

  def default_facets
    {
      model_types: {},
      organizations: {},
      statuses: [],
      visibilities: [],
      priorities: [],
      teams: {}
    }
  end

  def using_filters?
    params.keys.any? { |k| [:organization_id, :status, :visibility, :team_id, :priority, :created_after, :created_before].include?(k.to_sym) }
  end
end