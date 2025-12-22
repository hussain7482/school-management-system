class SchoolAdmin::EnrollmentsController < ApplicationController
  before_action :authorize_school_admin!
  before_action :set_enrollment, only: [ :approve, :deny ]

  def index
    authorize Enrollment
    # Show all pending enrollments for batches in this school
    # Use the scope for better readability and reusability
    @pending_enrollments = Enrollment.pending
      .for_school(current_user.school_id)
      .includes(:batch, :student, batch: :course)
  end

  def approve
    authorize @enrollment, :approve?
    if @enrollment.update(status: :approved)
      redirect_to school_admin_enrollments_path, notice: "Enrollment approved successfully"
    else
      redirect_to school_admin_enrollments_path, alert: "Failed to approve enrollment"
    end
  end

  def deny
    authorize @enrollment, :deny?
    if @enrollment.update(status: :denied)
      redirect_to school_admin_enrollments_path, notice: "Enrollment denied successfully"
    else
      redirect_to school_admin_enrollments_path, alert: "Failed to deny enrollment"
    end
  end

  private

  def set_enrollment
    @enrollment = Enrollment.for_school(current_user.school_id).find(params[:id])
  end
end
