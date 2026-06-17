class ApplicationController < ActionController::Base
  helper_method :current_user, :moderator?

  def current_user
    @current_user ||= User.find(session[:user_id]) if session[:user_id]
  end

  def moderator?
    current_user&.moderator?
  end

  def require_moderator
    unless moderator?
      redirect_to home_index_path, alert: "Access denied"
    end
  end

  def check_banned
    if current_user&.banned?
      session[:user_id] = nil
      redirect_to login_path, alert: "Your account has been banned"
    end
  end
end
