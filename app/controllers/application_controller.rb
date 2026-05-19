class ApplicationController < ActionController::Base
  before_action :authenticate_user!, unless: :devise_controller?
  around_action :switch_locale
  helper_method :current_account

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  def after_sign_in_path_for(resource)
    return admin_path if resource.respond_to?(:admin?) && resource.admin?

    dashboard_path
  end

  private

  def current_account
    current_user&.primary_account
  end

  def default_url_options
    return {} if I18n.locale == I18n.default_locale

    { locale: I18n.locale }
  end

  def switch_locale(&action)
    locale = params[:locale]&.to_sym
    locale = I18n.default_locale unless I18n.available_locales.include?(locale)

    I18n.with_locale(locale, &action)
  end
end
