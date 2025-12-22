class EnrollmentPolicy < ApplicationPolicy
  # SchoolAdmin can see enrollments for batches in their school
  # Students can see their own enrollments
  def index?
    user.school_admin? || user.student?
  end

  # Students can create enrollment requests for themselves
  def create?
    user.student? && record.student_id == user.id
  end

  # SchoolAdmin can approve enrollments for batches in their school
  def approve?
    school_admin_owns_batch?
  end

  # SchoolAdmin can deny enrollments for batches in their school
  def deny?
    school_admin_owns_batch?
  end

  private

  def school_admin_owns_batch?
    return false unless user.school_admin?
    return false unless record.respond_to?(:batch)

    record.batch.course.school_id == user.school_id
  end
end
