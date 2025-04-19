class ArticleTaggingsController < InheritedResources::Base

  private

    def article_tagging_params
      params.require(:article_tagging).permit(:article_id, :tag_id, :user_id)
    end

end
