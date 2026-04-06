class TasksController < ApplicationController
  before_action :require_login
  before_action :set_course
  before_action :set_task, only: [:show, :edit, :update, :destroy]
  before_action :authorize_course

  def index
    @tasks = @course.tasks
  end

  def show
  end

  def new
    @task = @course.tasks.new
  end

  def create
    @task = @course.tasks.new(task_params)
    if @task.save
      redirect_to course_task_path(@course, @task), notice: "Task created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @task.update(task_params)
      redirect_to course_task_path(@course, @task), notice: "Task updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    redirect_to course_tasks_path(@course), notice: "Task deleted successfully."
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end

  def set_task
    @task = @course.tasks.find(params[:id])
  end

  def authorize_course
    redirect_to courses_path, alert: "Not authorized." unless @course.user == current_user
  end

  def task_params
  params.require(:task).permit(:title, :description, :due_date, :status, tag_ids: [])
  end
end
