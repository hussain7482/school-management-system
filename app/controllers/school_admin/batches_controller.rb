class SchoolAdmin::BatchesController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_school_admin!
  before_action :set_course
  before_action :set_batch, only: [:show, :edit, :update, :destroy, :add_student]

  def index
    @batches = @course.batches
  end

  def show
    @enrollments = @batch.enrollments.includes(:student)
    @pending_enrollments = @batch.enrollments.pending.includes(:student)
    @approved_enrollments = @batch.enrollments.approved.includes(:student)
    @available_students = current_user.school.students.where.not(id: @batch.students.pluck(:id))
  end

  def add_student
    @batch = current_user.school.courses.find(params[:course_id]).batches.find(params[:id])
    student = current_user.school.students.find(params[:student_id])
    
    enrollment = @batch.enrollments.find_or_initialize_by(student: student)
    enrollment.status = :approved
    
    if enrollment.save
      redirect_to school_admin_course_batch_path(@batch.course, @batch), notice: "Student added to batch successfully"
    else
      redirect_to school_admin_course_batch_path(@batch.course, @batch), alert: enrollment.errors.full_messages.join(", ")
    end
  end

  def new
    @batch = @course.batches.build
  end

  def create
    @batch = @course.batches.build(batch_params)

    if @batch.save
      redirect_to school_admin_course_batch_path(@course, @batch), notice: "Batch created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @batch.update(batch_params)
      redirect_to school_admin_course_batch_path(@course, @batch), notice: "Batch updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @batch.destroy
    redirect_to school_admin_course_path(@course), notice: "Batch deleted successfully"
  end

  private

  def authorize_school_admin!
    redirect_to root_path unless current_user.school_admin?
  end

  def set_course
    @course = current_user.school.courses.find(params[:course_id])
  end

  def set_batch
    @batch = @course.batches.find(params[:id])
  end

  def batch_params
    params.require(:batch).permit(:name, :start_date, :end_date)
  end
end
