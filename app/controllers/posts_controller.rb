class PostsController < ApplicationController
  before_action :authorize_user, except: [:index]

  def index
    @posts = Post.order(created_at: :desc).page(params[:page]).per(10)
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to home_index_path, notice: "Post created"
    else
      redirect_to home_index_path, alert: @post.errors.full_messages.join(", ")
    end
  end

  def destroy
    @post = Post.find(params[:id])
    if current_user == @post.user || moderator?
      @post.destroy
      redirect_back fallback_location: home_index_path, notice: "Post deleted"
    else
      redirect_back fallback_location: home_index_path, alert: "You can not delete this post"
    end
  end

  private

  def post_params
    params.require(:post).permit(:content)
  end

  def authorize_user
    redirect_to login_path unless current_user
  end
end

