class Admin::SchoolAdminsController < ApplicationController
  before_action :authorize_admin!

  def index
    @school_admins = User.school_admin.includes(:school).order(:email)
  end

  def create
    @school_admin = User.new(school_admin_params)
    @school_admin.role = :school_admin
    @school = School.find(params[:school_id]) if params[:school_id].present?

    @school_admin.school = @school if @school

    if @school_admin.save
      redirect_to admin_school_admins_path, notice: "School Admin created successfully"
    else
      load_schools
      render :new, status: :unprocessable_entity
    end
  end

  def new
    @school_admin = User.new
    load_schools
  end

  private

  def load_schools
    @schools = School.order(:name)
  end

  def school_admin_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end
