class Api::SessionsController < Api::BaseController
  def create
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      render json: {
        message: "Logged in successfully.",
        user: {
          id: user.id,
          name: user.name,
          email: user.email
        }
      }, status: :ok
    else
      render json: { error: "Invalid email or password." }, status: :unauthorized
    end
  end
end