class Api::CoursesController < Api::BaseController
  before_action :require_login

  def index
    courses = current_user.courses
    render json: courses.as_json(only: [:id, :title, :description])
  end

  def show
    course = current_user.courses.find(params[:id])
    render json: course.as_json(
      only: [:id, :title, :description],
      include: {
        tasks: { only: [:id, :title, :description, :due_date, :status] }
      }
    )
  end
end