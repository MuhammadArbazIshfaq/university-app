class LoginsController < ApplicationController
  skip_before_action :require_login, only: [:new, :create]
  def new
    # Don't need @student for login form
  end

  def create
    email = params[:email]
    password = params[:password]

    # Debug logging
    Rails.logger.info "Login attempt for email: #{email}"
    
    @student = Student.find_by(email: email)
    
    if @student&.authenticate(password)
      session[:student_id] = @student.id
      redirect_to students_path, notice: "Logged in successfully."
    else
      # Log for debugging
      Rails.logger.info "Login failed for email: #{email}"
      Rails.logger.info "Student found: #{!!@student}"
      
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:student_id] = nil
    redirect_to login_path, notice: "Logged out successfully."
  end
end