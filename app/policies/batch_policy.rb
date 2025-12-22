class BatchPolicy < ApplicationPolicy
  # SchoolAdmin can only manage batches from courses in their school
  def index?
    # For class-level authorization, just check if user is school_admin
    user.school_admin?
  end

  def show?
    school_admin_owns_course?
  end

  def create?
    school_admin_owns_course?
  end

  def new?
    create?
  end

  def update?
    school_admin_owns_course?
  end

  def edit?
    update?
  end

  def destroy?
    school_admin_owns_course?
  end

  # SchoolAdmin can add students to batches in their school
  def add_student?
    school_admin_owns_course?
  end

  private

  def school_admin_owns_course?
    return false unless user.school_admin?
    return false unless record.respond_to?(:course)

    record.course.school_id == user.school_id
  end
end
