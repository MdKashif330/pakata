class SessionsController < Devise::SessionsController
  def new
    super
  end

  def create
    self.resource = warden.authenticate!(auth_options)
    if resource.superadmin? || resource.verified?
      set_flash_message(:notice, :signed_in) if is_navigational_format?
      sign_in(resource_name, resource)
      yield resource if block_given?
      respond_with resource, location: after_sign_in_path_for(resource)
    else
      # flash[:error] = t("clients.already_connected_error")
      flash[:error] = "Please complete your sign up process"
      sign_out(resource)
      redirect_to new_user_session_path
    end
  end
end
