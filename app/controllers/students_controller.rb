class StudentsController < ApplicationController
  skip_before_action :require_login, only: [:new, :create]

  before_action :set_student, only: [:show, :edit, :update]
  before_action :require_same_student, only: [:edit, :update]
  def index
    @students = Student.all
  end
  
  def new
    @student = Student.new
  end

  def create
    @student = Student.new(student_params)

    if @student.save
      redirect_to students_path, notice: "Student was successfully created."
    else
      flash.now[:alert] = "There were errors in your submission."
      render :new, status: :unprocessable_entity
    end
  end

def show
  end

  def edit
    

  end

  def update
    if @student.update(student_params)
      redirect_to students_path, notice: "Student was successfully updated."
    else
      flash.now[:alert] = "There were errors in your submission."
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def student_params
    params.require(:student).permit(:name, :email, :password, :password_confirmation)
  end

  def set_student
    @student = Student.find(params[:id])
  end

  def require_same_student
    if current_user != @student
      flash[:alert] = "You can only edit your own profile."
      redirect_to students_path
    end
  end
end