class BansController < ApplicationController
  before_action :require_moderator

  def create
    @user = User.find(params[:user_id])
    @user.update(banned: true)
    redirect_to @user, notice: "User banned"
  end

  def destroy
    @user = User.find(params[:user_id])
    @user.update(banned: false)
    redirect_to @user, notice: "User unbanned"
  end
end
