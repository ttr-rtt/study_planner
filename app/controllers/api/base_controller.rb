class Api::BaseController < ActionController::API
  include ActionController::Cookies

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def require_login
    unless current_user
      render json: { error: "You must be logged in first." }, status: :unauthorized
    end
  end
end