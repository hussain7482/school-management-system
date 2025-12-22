class SchoolAdmin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_school_admin!

  def index
    @school = current_user.school
    @courses_count = @school.courses.count
    @batches_count = Batch.joins(:course)
                          .where(courses: { school_id: current_user.school_id })
                          .count
    @students_count = User.student
                          .where(school_id: current_user.school_id)
                          .count
    @pending_enrollments_count = Enrollment.pending
                                          .joins(batch: :course)
                                          .where(courses: { school_id: current_user.school_id })
                                          .count
  end

  private

  def authorize_school_admin!
    redirect_to root_path unless current_user.school_admin?
  end
end
