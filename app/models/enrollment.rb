class Enrollment < ApplicationRecord
  belongs_to :batch
  belongs_to :student, class_name: "User"

  enum :status, {
    pending: 0,
    approved: 1,
    denied: 2
  }

  validates :batch_id, uniqueness: { scope: :student_id, message: "Student is already enrolled or has a pending request for this batch" }

  scope :for_school, ->(school_id) { joins(batch: :course).where(courses: { school_id: school_id }) }
end
