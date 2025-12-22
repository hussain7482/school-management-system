class BatchPolicy < ApplicationPolicy
  # SchoolAdmin can only manage batches from courses in their school
  def index?
    user.school_admin? && record.course.school_id == user.school_id
  end

  def show?
    user.school_admin? && record.course.school_id == user.school_id
  end

  def create?
    user.school_admin? && record.course.school_id == user.school_id
  end

  def new?
    create?
  end

  def update?
    user.school_admin? && record.course.school_id == user.school_id
  end

  def edit?
    update?
  end

  def destroy?
    user.school_admin? && record.course.school_id == user.school_id
  end

  # SchoolAdmin can add students to batches in their school
  def add_student?
    user.school_admin? && record.course.school_id == user.school_id
  end
end
