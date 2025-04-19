class SearchController < ApplicationController
  def index
    @search_service = SearchService.new(search_params)
    @search_results = @search_service.search
    
    respond_to do |format|
      format.html
      format.json { render json: @search_results }
      format.turbo_stream if turbo_stream_request?
    end
  end
  
  def suggestions
    @term = params[:term]
    return render json: [] if @term.blank? || @term.length < 2
    
    # Get top 3 matches from each model for suggestions
    suggestions = []
    
    SearchService::SEARCHABLE_MODELS.each do |model|
      next unless model.respond_to?(:search_by_term)
      
      model.search_by_term(@term).limit(3).each do |record|
        name = record.respond_to?(:name) ? record.name : record.to_s
        suggestions << {
          id: record.id,
          name: name,
          model: model.name,
          path: polymorphic_path(record)
        }
      end
    end
    
    # Also add search term as a suggestion
    suggestions << {
      id: nil,
      name: "Search for \"#{@term}\"",
      model: "search",
      path: search_path(term: @term)
    }
    
    render json: suggestions
  end
  
  private
  
  def search_params
    params.permit(
      :term, :model_type, :organization_id, :status, :visibility,
      :team_id, :priority, :created_after, :created_before, :page, :per_page
    )
  end
  
  def turbo_stream_request?
    request.headers["Accept"]&.include?("text/vnd.turbo-stream.html")
  end
end