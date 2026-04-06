class Api::UsersController < Api::BaseController
  def create
    user = User.new(user_params)

    if user.save
      session[:user_id] = user.id
      render json: {
        message: "Account created successfully.",
        user: {
          id: user.id,
          name: user.name,
          email: user.email
        }
      }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end
