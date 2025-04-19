class Users::OmniauthCallbacksController < Devise::OmniauthCallbacksController
  def google_oauth2
    info = request.env['omniauth.auth']
    @user = User.find_or_initialize_by(google_uid: info.uid)
    @user.assign_attributes(
      email: info.info.email,
      username: info.info.name,
      google_token: info.credentials.token,
      password: Devise.friendly_token[0, 20]
    )
    @user.save!
    sign_in_and_redirect @user, event: :authentication
  end

  def failure
    redirect_to root_path, alert: "Google authentication failed."
  end
end