class CommentsController < ApplicationController
  before_action :authorize_user

  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user
    if @comment.save
      redirect_back fallback_location: home_index_path, notice: "Comment added"
    else
      redirect_back fallback_location: home_index_path, alert: "Comment failed"
    end
  end

  def destroy
    @comment = Comment.find(params[:id])
    if current_user == @comment.user || moderator?
      @comment.destroy
      redirect_back fallback_location: home_index_path, notice: "Comment deleted"
    else
      redirect_back fallback_location: home_index_path, alert: "You can not delete this comment"
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end

  def authorize_user
    redirect_to login_path unless current_user
  end
end
