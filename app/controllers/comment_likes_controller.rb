class CommentLikesController < ApplicationController
  before_action :authorize_user

  def create
    @comment = Comment.find(params[:comment_id])
    @like = @comment.comment_likes.build(user: current_user)
    if @like.save
      redirect_back fallback_location: home_index_path, notice: "Liked comment"
    else
      redirect_back fallback_location: home_index_path, alert: "Already liked"
    end
  end

  def destroy
    @like = CommentLike.find(params[:id])
    @like.destroy
    redirect_back fallback_location: home_index_path
  end

  private

  def authorize_user
    redirect_to login_path unless current_user
  end
end
