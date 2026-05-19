class Users::RegistrationsController < Devise::RegistrationsController
  def build_resource(hash = {})
    super
    resource.role = :user
  end

  private

  def sign_up_params
    params.require(:user).permit(:email, :password, :password_confirmation, :account_name)
  end
end
