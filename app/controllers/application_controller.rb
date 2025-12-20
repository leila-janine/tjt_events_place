class ApplicationController < ActionController::Base
  include SessionsHelper
  
  # Optional: Method to force login for protected pages
  def require_login
    unless logged_in?
      redirect_to login_path, alert: "You must be logged in to access this section"
    end
  end
end