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

  def after_sign_in_path_for(resource)
    case resource.role
    when "admin"
      admin_dashboard_index_path
    when "school_admin"
      school_admin_dashboard_index_path
    when "student"
      student_dashboard_index_path
    else
      root_path
    end
  end
end
