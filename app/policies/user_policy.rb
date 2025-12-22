class UserPolicy < ApplicationPolicy
  # Admin can create SchoolAdmins
  def create?
    user.admin? && record.role == "school_admin"
  end

  def new?
    create?
  end

  # Admin can view all school admins
  def index?
    user.admin?
  end
end
