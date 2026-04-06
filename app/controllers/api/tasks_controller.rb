class Api::TasksController < Api::BaseController
  before_action :require_login
  before_action :set_course

  def index
    tasks = @course.tasks
    render json: tasks.as_json(
      only: [:id, :title, :description, :due_date, :status]
    )
  end

  def show
    task = @course.tasks.find(params[:id])
    render json: task.as_json(
      only: [:id, :title, :description, :due_date, :status],
      include: {
        tags: { only: [:id, :name] }
      }
    )
  end

  private

  def set_course
    @course = current_user.courses.find(params[:course_id])
  end
end
