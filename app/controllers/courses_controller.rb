class CoursesController < ApplicationController
  skip_before_action :require_login 
  def index
    @courses = Course.all
  end
  def new
    # @course = Course.new
  end
end
