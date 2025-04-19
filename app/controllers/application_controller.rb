class ApplicationController < ActionController::Base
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

  # Method to get the current admin user for ActiveAdmin
  def current_admin_user
    # Use a memoized instance variable to prevent stack overflow
    return @_current_admin_user if defined?(@_current_admin_user)
    
    Rails.logger.debug "ADMIN DEBUG: Checking admin authentication"
    Rails.logger.debug "ADMIN DEBUG: warden.authenticated?(:admin_user) = #{warden.authenticated?(:admin_user)}"
    Rails.logger.debug "ADMIN DEBUG: user_signed_in? = #{user_signed_in?}" if respond_to?(:user_signed_in?)
    Rails.logger.debug "ADMIN DEBUG: current_user = #{current_user.inspect}" if respond_to?(:current_user) && current_user
    
    @_current_admin_user = 
      if warden.authenticated?(:admin_user)
        admin = warden.user(scope: :admin_user)
        Rails.logger.debug "ADMIN DEBUG: Using admin_user: #{admin.inspect}"
        admin
      elsif respond_to?(:user_signed_in?) && user_signed_in? && current_user.admin?
        Rails.logger.debug "ADMIN DEBUG: Using regular user with admin flag: #{current_user.inspect}"
        current_user
      else
        Rails.logger.debug "ADMIN DEBUG: No admin user found"
        nil
      end
  end
end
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

  # Method to get the current admin user for ActiveAdmin
  def current_admin_user
    # Use a memoized instance variable to prevent stack overflow
    return @_current_admin_user if defined?(@_current_admin_user)
    
    Rails.logger.debug "ADMIN DEBUG: Checking admin authentication"
    Rails.logger.debug "ADMIN DEBUG: warden.authenticated?(:admin_user) = #{warden.authenticated?(:admin_user)}"
    Rails.logger.debug "ADMIN DEBUG: user_signed_in? = #{user_signed_in?}" if respond_to?(:user_signed_in?)
    Rails.logger.debug "ADMIN DEBUG: current_user = #{current_user.inspect}" if respond_to?(:current_user) && current_user
    
    @_current_admin_user = 
      if warden.authenticated?(:admin_user)
        admin = warden.user(scope: :admin_user)
        Rails.logger.debug "ADMIN DEBUG: Using admin_user: #{admin.inspect}"
        admin
      elsif respond_to?(:user_signed_in?) && user_signed_in? && current_user.admin?
        Rails.logger.debug "ADMIN DEBUG: Using regular user with admin flag: #{current_user.inspect}"
        current_user
      else
        Rails.logger.debug "ADMIN DEBUG: No admin user found"
        nil
      end
  end
