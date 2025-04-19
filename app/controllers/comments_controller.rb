class CommentsController < InheritedResources::Base

  private

    def comment_params
      params.require(:comment).permit(:content, :article_id, :user_id, :parent_comment_id, :status)
    end

end
