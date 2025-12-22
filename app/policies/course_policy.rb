class CoursePolicy < ApplicationPolicy
  # SchoolAdmin can only manage courses from their school
  def index?
    user.school_admin? && record.school_id == user.school_id
  end

  def show?
    user.school_admin? && record.school_id == user.school_id
  end

  def create?
    user.school_admin?
  end

  def new?
    create?
  end

  def update?
    user.school_admin? && record.school_id == user.school_id
  end

  def edit?
    update?
  end

  def destroy?
    user.school_admin? && record.school_id == user.school_id
  end
end
