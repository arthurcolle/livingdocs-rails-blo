class ArticlesController < InheritedResources::Base

  private

    def article_params
      params.require(:article).permit(:title, :slug, :content, :summary, :knowledge_base_id, :user_id, :published_at, :status, :view_count, :upvotes)
    end

end
