class Student::EnrollmentsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_student!
  before_action :set_batch, only: [ :create ]

  def index
    @enrollments = current_user.enrollments.includes(:batch, batch: :course).order(created_at: :desc)
  end

  def create
    @enrollment = current_user.enrollments.build(batch: @batch, status: :pending)

    if @enrollment.save
      redirect_to student_enrollments_path, notice: "Enrollment request submitted successfully"
    else
      redirect_to student_dashboard_index_path, alert: @enrollment.errors.full_messages.join(", ")
    end
  end

  private

  def authorize_student!
    redirect_to root_path unless current_user.student?
  end

  def set_batch
    @batch = Batch.find(params[:batch_id])
  end
end
