class SchoolAdmin::BatchesController < ApplicationController
  before_action :authorize_school_admin!
  before_action :set_course
  before_action :set_batch, only: [ :show, :edit, :update, :destroy, :add_student ]

  def index
    authorize Batch
    @batches = @course.batches.order(:name)
  end

  def show
    authorize @batch
    # Use associations with scopes for better performance
    @enrollments = @batch.enrollments.includes(:student)
    @pending_enrollments = @batch.pending_enrollments.includes(:student)
    @approved_enrollments = @batch.approved_enrollments.includes(:student)
    # Use subquery instead of pluck to avoid loading all IDs into memory
    @available_students = current_user.school.students.where.not(id: @batch.students.select(:id))
  end

  def add_student
    authorize @batch, :add_student?
    # @batch is already set by set_batch before_action, no need to query again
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
    authorize @batch
  end

  def create
    @batch = @course.batches.build(batch_params)
    authorize @batch

    if @batch.save
      redirect_to school_admin_course_batch_path(@course, @batch), notice: "Batch created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @batch
  end

  def update
    authorize @batch
    if @batch.update(batch_params)
      redirect_to school_admin_course_batch_path(@course, @batch), notice: "Batch updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @batch
    @batch.destroy
    redirect_to school_admin_course_path(@course), notice: "Batch deleted successfully"
  end

  private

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
