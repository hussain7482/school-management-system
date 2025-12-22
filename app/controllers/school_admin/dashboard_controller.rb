class SchoolAdmin::DashboardController < ApplicationController
  before_action :authorize_school_admin!

  def index
    @school = current_user.school
    # Optimize queries by using single query with joins
    @courses_count = @school.courses.count
    @batches_count = Batch.joins(:course).where(courses: { school_id: @school.id }).count
    @students_count = @school.students.count
    @pending_enrollments_count = Enrollment.pending
                                          .joins(batch: :course)
                                          .where(courses: { school_id: @school.id })
                                          .count
  end
end
