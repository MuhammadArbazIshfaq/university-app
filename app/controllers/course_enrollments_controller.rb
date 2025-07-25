class CourseEnrollmentsController < ApplicationController
  def create
    course_to_add = Course.find(params[:course_id])
    @student_course = StudentCourse.new(student_id: current_user.id, course_id: course_to_add.id)
    
    if @student_course.save
      redirect_to courses_path, notice: "Successfully enrolled in #{course_to_add.name}!"
    else
      redirect_to courses_path, alert: "There was an error enrolling in the course."
    end
  end

  private

  def course_enrollment_params
    params.permit(:course_id)
  end
end
