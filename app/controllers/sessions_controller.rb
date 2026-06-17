class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:email])
    if user&.banned?
      render :new, alert: "Your account has been banned"
    elsif user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to home_index_path, notice: "Logged in successfully"
    else
      render :new, alert: "Invalid email or password"
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Logged out"
  end
end
