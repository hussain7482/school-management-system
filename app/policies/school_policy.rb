class SchoolPolicy < ApplicationPolicy
  # Admin can manage all schools
  def index?
    user.admin?
  end

  def show?
    user.admin?
  end

  def create?
    user.admin?
  end

  def new?
    create?
  end

  def update?
    # Admin can update any school, SchoolAdmin can only update their own school
    user.admin? || (user.school_admin? && record.id == user.school_id)
  end

  def edit?
    update?
  end

  def destroy?
    user.admin?
  end
end
