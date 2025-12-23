require 'rails_helper'

RSpec.describe EnrollmentPolicy, type: :policy do
  subject { described_class }

  let(:school) { create(:school) }
  let(:other_school) { create(:school) }
  let(:school_admin) { create(:user, :school_admin, school: school) }
  let(:other_school_admin) { create(:user, :school_admin, school: other_school) }
  let(:admin) { create(:user, :admin) }
  let(:student) { create(:user, :student, school: school) }
  let(:other_student) { create(:user, :student, school: school) }
  let(:course) { create(:course, school: school) }
  let(:batch) { create(:batch, course: course) }
  let(:enrollment) { create(:enrollment, batch: batch, student: student) }

  describe '#index?' do
    it 'allows school_admin' do
      policy = described_class.new(school_admin, Enrollment)
      expect(policy.index?).to be true
    end

    it 'allows student' do
      policy = described_class.new(student, Enrollment)
      expect(policy.index?).to be true
    end

    it 'denies admin' do
      policy = described_class.new(admin, Enrollment)
      expect(policy.index?).to be false
    end
  end

  describe '#create?' do
    it 'allows student to create their own enrollment' do
      enrollment = build(:enrollment, batch: batch, student: student)
      policy = described_class.new(student, enrollment)
      expect(policy.create?).to be true
    end

    it 'denies student to create enrollment for other student' do
      enrollment = build(:enrollment, batch: batch, student: other_student)
      policy = described_class.new(student, enrollment)
      expect(policy.create?).to be false
    end

    it 'denies school_admin' do
      policy = described_class.new(school_admin, enrollment)
      expect(policy.create?).to be false
    end

    it 'denies admin' do
      policy = described_class.new(admin, enrollment)
      expect(policy.create?).to be false
    end
  end

  describe '#approve?' do
    it 'allows school_admin from the same school' do
      policy = described_class.new(school_admin, enrollment)
      expect(policy.approve?).to be true
    end

    it 'denies school_admin from different school' do
      policy = described_class.new(other_school_admin, enrollment)
      expect(policy.approve?).to be false
    end

    it 'denies admin' do
      policy = described_class.new(admin, enrollment)
      expect(policy.approve?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, enrollment)
      expect(policy.approve?).to be false
    end
  end

  describe '#deny?' do
    it 'allows school_admin from the same school' do
      policy = described_class.new(school_admin, enrollment)
      expect(policy.deny?).to be true
    end

    it 'denies school_admin from different school' do
      policy = described_class.new(other_school_admin, enrollment)
      expect(policy.deny?).to be false
    end

    it 'denies admin' do
      policy = described_class.new(admin, enrollment)
      expect(policy.deny?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, enrollment)
      expect(policy.deny?).to be false
    end
  end
end
