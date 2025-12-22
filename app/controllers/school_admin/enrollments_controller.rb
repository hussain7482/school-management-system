class SchoolAdmin::EnrollmentsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_school_admin!
  before_action :set_enrollment, only: [ :approve, :deny ]

  def index
    # Show all pending enrollments for batches in this school
    @pending_enrollments = Enrollment.pending
      .joins(batch: :course)
      .where(courses: { school_id: current_user.school_id })
      .includes(:batch, :student, batch: :course)
  end

  def approve
    if @enrollment.update(status: :approved)
      redirect_to school_admin_enrollments_path, notice: "Enrollment approved successfully"
    else
      redirect_to school_admin_enrollments_path, alert: "Failed to approve enrollment"
    end
  end

  def deny
    if @enrollment.update(status: :denied)
      redirect_to school_admin_enrollments_path, notice: "Enrollment denied successfully"
    else
      redirect_to school_admin_enrollments_path, alert: "Failed to deny enrollment"
    end
  end

  private

  def authorize_school_admin!
    redirect_to root_path unless current_user.school_admin?
  end

  def set_enrollment
    @enrollment = Enrollment.joins(batch: :course)
      .where(courses: { school_id: current_user.school_id })
      .find(params[:id])
  end
end
