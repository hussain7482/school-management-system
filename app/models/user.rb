class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, {
    admin: 0,
    school_admin: 1,
    student: 2
  }

  belongs_to :school, optional: true

  # For students
  has_many :enrollments, foreign_key: :student_id, dependent: :destroy
  has_many :batches, through: :enrollments
  has_many :approved_enrollments, -> { approved }, class_name: "Enrollment", foreign_key: :student_id
  has_many :approved_batches, through: :approved_enrollments, source: :batch

  validates :email, presence: true, uniqueness: true
  validates :role, presence: true

  # Validate school_id presence for school_admin and student roles
  validate :school_required_for_school_roles

  private

  def school_required_for_school_roles
    if (school_admin? || student?) && school_id.blank?
      errors.add(:school_id, "is required for #{role} role")
    end
  end
end
