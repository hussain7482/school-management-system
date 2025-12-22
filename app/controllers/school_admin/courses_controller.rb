class SchoolAdmin::CoursesController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_school_admin!
  before_action :set_course, only: [ :show, :edit, :update, :destroy ]

  def index
    @courses = current_user.school.courses
  end

  def show
    @batches = @course.batches
  end

  def new
    @course = current_user.school.courses.build
  end

  def create
    @course = current_user.school.courses.build(course_params)

    if @course.save
      redirect_to school_admin_course_path(@course), notice: "Course created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @course.update(course_params)
      redirect_to school_admin_course_path(@course), notice: "Course updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @course.destroy
    redirect_to school_admin_courses_path, notice: "Course deleted successfully"
  end

  private

  def authorize_school_admin!
    redirect_to root_path unless current_user.school_admin?
  end

  def set_course
    @course = current_user.school.courses.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:name, :description)
  end
end
