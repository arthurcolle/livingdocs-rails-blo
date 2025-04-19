class SemanticSearchController < ApplicationController
  before_action :authenticate_user!

  # GET /:resource/semantic_search?query=...
  def index
    resource = params[:resource]
    begin
      model = resource.singularize.camelize.constantize
    rescue NameError
      return head :not_found
    end
    # only allow searchable models
    fields = model.respond_to?(:get_semantic_text_fields) ? model.get_semantic_text_fields : []
    return head :forbidden if fields.empty?
    @results = SemanticSearchService.new.search(model, params[:query].to_s)
    # set instance variable for view
    ivar = "@#{resource}"
    instance_variable_set(ivar, @results)
    render template: "#{resource}/index"
  end
end