class StudentCoursesController < ApplicationController
  def create
    course_to_add=Course.find(params[:course_id])
    @student_course = StudentCourse.new(student_id: current_user.id, course_id: course_to_add.id)
    if @student_course.save
      redirect_to @student_course.student, notice: "Successfully enrolled in course."
    else
      flash.now[:alert] = "There was an error enrolling in the course."
      render :new
    end
  end

  private

  def student_course_params
    params.require(:student_course).permit(:student_id, :course_id)
  end
end
