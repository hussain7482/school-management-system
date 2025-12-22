class Admin::SchoolsController < ApplicationController
  before_action :authorize_admin!
  before_action :set_school, only: %i[edit update destroy]

  def index
    authorize School
    @schools = School.order(:name)
  end

  def new
    @school = School.new
    authorize @school
  end

  def create
    @school = School.new(school_params)
    authorize @school

    if @school.save
      redirect_to admin_schools_path, notice: "School created successfully"
    else
      render :new
    end
  end

  def edit
    authorize @school
  end

  def update
    authorize @school

    if @school.update(school_params)
      redirect_to admin_schools_path, notice: "School updated successfully"
    else
      render :edit
    end
  end

  def destroy
    authorize @school
    @school.destroy
    redirect_to admin_schools_path, notice: "School deleted"
  end

  private

  def set_school
    @school = School.find(params[:id])
  end

  def school_params
    params.require(:school).permit(:name, :address)
  end
end
