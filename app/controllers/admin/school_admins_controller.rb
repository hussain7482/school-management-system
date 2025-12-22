class Admin::SchoolAdminsController < ApplicationController
  before_action :authorize_admin

  def index
    @school_admins = User.school_admin.includes(:school)
  end

  def create
    @school_admin = User.new(school_admin_params)
    @school_admin.role = :school_admin
    @school = School.find(params[:school_id]) if params[:school_id].present?

    if @school
      @school_admin.school = @school
    end

    if @school_admin.save
      redirect_to admin_school_admins_path, notice: "School Admin created successfully"
    else
      @schools = School.all
      render :new, status: :unprocessable_entity
    end
  end

  def new
    @school_admin = User.new
    @schools = School.all
  end

  private

  def authorize_admin
    redirect_to root_path unless current_user.admin?
  end

  def school_admin_params
    params.require(:user).permit(:email, :password, :password_confirmation)
  end
end

