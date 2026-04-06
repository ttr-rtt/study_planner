class CoursesController < ApplicationController
  before_action :require_login
  before_action :set_course, only: [:show, :edit, :update, :destroy]
  before_action :authorize_course, only: [:show, :edit, :update, :destroy]

  def index
    @courses = current_user.courses
  end

  def show
  end

  def new
    @course = current_user.courses.new
  end

  def create
    @course = current_user.courses.new(course_params)
    if @course.save
      redirect_to @course, notice: "Course created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @course.update(course_params)
      redirect_to @course, notice: "Course updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @course.destroy
    redirect_to courses_path, notice: "Course deleted successfully."
  end

  private

  def set_course
    @course = Course.find(params[:id])
  end

  def authorize_course
    redirect_to courses_path, alert: "Not authorized." unless @course.user == current_user
  end

  def course_params
    params.require(:course).permit(:title, :description)
  end
end
