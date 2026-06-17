class HomeController < ApplicationController
  before_action :check_banned

  def index
    if current_user
      @post = Post.new
      @all_users = User.where.not(id: current_user.id)
      @filter = params[:filter] || "all"

      if @filter == "following"
        @posts = Post.where(user_id: current_user.following.pluck(:id)).or(Post.where(user_id: current_user.id)).order(created_at: :desc).page(params[:page]).per(10)
      else
        @posts = Post.order(created_at: :desc).page(params[:page]).per(10)
      end
    else
      redirect_to login_path
    end
  end
end
