class Batch < ApplicationRecord
  belongs_to :course
  has_many :enrollments, dependent: :destroy
  has_many :students, through: :enrollments, source: :student
  has_many :pending_enrollments, -> { pending }, class_name: "Enrollment"
  has_many :approved_enrollments, -> { approved }, class_name: "Enrollment"

  validates :name, presence: true
  validates :start_date, presence: true
  validates :end_date, presence: true
  validate :end_date_after_start_date

  scope :for_school, ->(school_id) { joins(:course).where(courses: { school_id: school_id }) }

  private

  def end_date_after_start_date
    return if end_date.blank? || start_date.blank?

    errors.add(:end_date, "must be after start date") if end_date < start_date
  end
end
