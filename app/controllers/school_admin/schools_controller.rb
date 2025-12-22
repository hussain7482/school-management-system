class SchoolAdmin::SchoolsController < ApplicationController
  before_action :authorize_school_admin!
  before_action :set_school

  def edit
    authorize @school
  end

  def update
    authorize @school
    if @school.update(school_params)
      redirect_to school_admin_dashboard_index_path, notice: "School information updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_school
    @school = current_user.school
  end

  def school_params
    params.require(:school).permit(:name, :address)
  end
end
