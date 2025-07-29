class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :require_login 
  helper_method :current_user, :logged_in?, :admin_user?

  def current_user
    @current_user ||= Student.find_by(id: session[:student_id]) if session[:student_id]
  end

  def logged_in?
    !!current_user
  end

  def admin_user?
    logged_in? && current_user.admin?
  end

  def require_admin
    unless admin_user?
      flash[:alert] = "You must be an admin to access this section."
      redirect_to root_path
    end
  end

  def authenticate_user!
    redirect_to login_path, alert: "You must be logged in to access this page." unless current_user     
  end

  def require_login
    unless logged_in?
      flash[:alert] = "You must be logged in to access this section."
      redirect_to login_path
    end
  end
end
