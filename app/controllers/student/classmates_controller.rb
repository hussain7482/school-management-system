class Student::ClassmatesController < ApplicationController
  before_action :authorize_student!
  before_action :set_batch

  def index
    # Only show classmates if student is approved in this batch
    # Use exists? instead of include? to avoid loading all approved batches
    unless current_user.approved_enrollments.exists?(batch_id: @batch.id)
      redirect_to student_dashboard_index_path, alert: "You are not enrolled in this batch"
      return
    end

    @classmates = @batch.students.where.not(id: current_user.id)
    @enrollments = @batch.enrollments.approved.includes(:student).order(updated_at: :desc)
  end

  private

  def set_batch
    @batch = Batch.find(params[:batch_id])
  end
end
