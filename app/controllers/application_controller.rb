class ApplicationController < ActionController::Base
  include BrowserHelper
  
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  
  # Helpful method for debugging Devise authentication
  def debug_current_user
    if defined?(current_user) && current_user
      {
        class: current_user.class.name,
        id: current_user.id,
        email: current_user.email,
        admin: current_user.respond_to?(:admin?) ? current_user.admin? : nil,
        session: session.to_h.slice('warden.user.user.key', 'warden.user.admin_user.key')
      }
    else
      { error: "No current_user available" }
    end
  end
  
  # Method to authenticate admin users for ActiveAdmin
  def authenticate_admin_user!
    if admin_user_signed_in?
      true
    elsif user_signed_in? && current_user.admin?
      true
    else
      redirect_to new_user_session_path, alert: "You must be an admin to access this area."
    end
  end

end
