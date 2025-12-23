class ErrorsController < ApplicationController
  skip_before_action :authenticate_user!

  def not_found
    render status: :not_found
  end

  # Make dashboard_path_for_current_user available to views
  helper_method :dashboard_path_for_current_user
end
