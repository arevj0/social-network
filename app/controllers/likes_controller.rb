class LikesController < ApplicationController
  before_action :authorize_user

  def create
    @post = Post.find(params[:post_id])
    @like = @post.likes.build(user: current_user)
    if @like.save
      redirect_back fallback_location: home_index_path, notice: "Liked"
    else
      redirect_back fallback_location: home_index_path, alert: "Already liked"
    end
  end

  def destroy
    @like = Like.find(params[:id])
    @like.destroy
    redirect_back fallback_location: home_index_path
  end

  private

  def authorize_user
    redirect_to login_path unless current_user
  end
end
