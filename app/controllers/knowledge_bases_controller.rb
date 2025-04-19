class KnowledgeBasesController < ApplicationInheritedResourcesController
  
  private
    def knowledge_base_params
      params.require(:knowledge_base).permit(:name, :slug, :description, :organization_id, :team_id, :visibility, :category, :tags)
    end
end
