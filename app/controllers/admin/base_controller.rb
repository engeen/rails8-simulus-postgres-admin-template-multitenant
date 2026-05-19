class Admin::BaseController < ApplicationController
  before_action :ensure_admin!

  private

  def ensure_admin!
    return if current_user&.admin?

    sign_out(current_user) if current_user
    redirect_to new_user_session_path, alert: I18n.t("flash.admin_access_only")
  end
end
