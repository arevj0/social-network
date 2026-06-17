class UsersController < ApplicationController
  before_action :require_login, only: [:edit, :update]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id
      redirect_to home_index_path, notice: "Registered successfully"
    else
      render :new
    end
  end

  def show
    @user = User.find(params[:id])
    @posts = @user.posts.order(created_at: :desc)
  end

  def index
    @users = User.all
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    if @user.update(profile_params)
      redirect_to user_path(@user), notice: "Profile updated"
    else
      render :edit
    end
  end

  def search
    @query = params[:q].to_s.strip
    if @query.present?
      @users = User.where("name LIKE ?", "%#{@query}%").limit(20)
    else
      @users = []
    end
  end

  private

  def user_params
    params.require(:user).permit(:email, :name, :password, :avatar)
  end

  def profile_params
    params.require(:user).permit(:name, :avatar, :bio)
  end

  def require_login
    redirect_to login_path unless current_user
  end
end

