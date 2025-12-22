class SchoolAdmin::CoursesController < ApplicationController
  before_action :authorize_school_admin!
  before_action :set_course, only: [ :show, :edit, :update, :destroy ]

  def index
    authorize Course
    @courses = current_user.school.courses.order(:name)
  end

  def show
    authorize @course
    @batches = @course.batches.includes(:enrollments)
  end

  def new
    @course = current_user.school.courses.build
    authorize @course
  end

  def create
    @course = current_user.school.courses.build(course_params)
    authorize @course

    if @course.save
      redirect_to school_admin_course_path(@course), notice: "Course created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @course
  end

  def update
    authorize @course
    if @course.update(course_params)
      redirect_to school_admin_course_path(@course), notice: "Course updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @course
    @course.destroy
    redirect_to school_admin_courses_path, notice: "Course deleted successfully"
  end

  private

  def set_course
    @course = current_user.school.courses.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:name, :description)
  end
end
