class CoursesController < ApplicationController
  skip_before_action :require_login, only: [:index]
  before_action :require_admin, only: [:new, :create]

  def index
    @courses = Course.all
  end

  def new
    @course = Course.new
  end

  def create
    @course = Course.new(course_params)
    if @course.save
      redirect_to courses_path, notice: "Course '#{@course.name}' was created successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @course = Course.find(params[:id])
  end

  private

  def course_params
    params.require(:course).permit(:name, :short_name, :description)
  end
end
