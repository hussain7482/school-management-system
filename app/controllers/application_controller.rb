class ApplicationController < ActionController::Base
  include Pundit

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :authenticate_user!

  rescue_from Pundit::NotAuthorizedError do
    flash[:alert] = "You are not authorized to perform this action"
    redirect_to root_path
  end

  rescue_from ActiveRecord::RecordNotFound do
    flash[:alert] = "The record you are looking for could not be found"
    redirect_to dashboard_path_for_current_user
  end

  def after_sign_in_path_for(resource)
    role_paths = {
      "admin" => admin_dashboard_index_path,
      "school_admin" => school_admin_dashboard_index_path,
      "student" => student_dashboard_index_path
    }
    role_paths[resource.role] || root_path
  end

  private

  def dashboard_path_for_current_user
    return root_path unless current_user

    role = current_user.role.to_s
    role_paths = {
      "admin" => admin_dashboard_index_path,
      "school_admin" => school_admin_dashboard_index_path,
      "student" => student_dashboard_index_path
    }
    role_paths[role] || root_path
  end

  def authorize_admin!
    redirect_to root_path, alert: "You are not authorized to perform this action" unless current_user&.admin?
  end

  def authorize_school_admin!
    redirect_to root_path, alert: "You are not authorized to perform this action" unless current_user&.school_admin?
  end

  def authorize_student!
    redirect_to root_path, alert: "You are not authorized to perform this action" unless current_user&.student?
  end
end
