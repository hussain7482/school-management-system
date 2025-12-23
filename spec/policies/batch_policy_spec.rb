require 'rails_helper'

RSpec.describe BatchPolicy, type: :policy do
  subject { described_class }

  let(:school) { create(:school) }
  let(:other_school) { create(:school) }
  let(:school_admin) { create(:user, :school_admin, school: school) }
  let(:other_school_admin) { create(:user, :school_admin, school: other_school) }
  let(:admin) { create(:user, :admin) }
  let(:student) { create(:user, :student, school: school) }
  let(:course) { create(:course, school: school) }
  let(:batch) { create(:batch, course: course) }

  describe '#index?' do
    it 'allows school_admin' do
      policy = described_class.new(school_admin, Batch)
      expect(policy.index?).to be true
    end

    it 'denies admin' do
      policy = described_class.new(admin, Batch)
      expect(policy.index?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, Batch)
      expect(policy.index?).to be false
    end
  end

  describe '#show?' do
    it 'allows school_admin from the same school' do
      policy = described_class.new(school_admin, batch)
      expect(policy.show?).to be true
    end

    it 'denies school_admin from different school' do
      policy = described_class.new(other_school_admin, batch)
      expect(policy.show?).to be false
    end

    it 'denies admin' do
      policy = described_class.new(admin, batch)
      expect(policy.show?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, batch)
      expect(policy.show?).to be false
    end
  end

  describe '#create?' do
    it 'allows school_admin from the same school' do
      policy = described_class.new(school_admin, batch)
      expect(policy.create?).to be true
    end

    it 'denies school_admin from different school' do
      policy = described_class.new(other_school_admin, batch)
      expect(policy.create?).to be false
    end

    it 'denies admin' do
      policy = described_class.new(admin, batch)
      expect(policy.create?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, batch)
      expect(policy.create?).to be false
    end
  end

  describe '#new?' do
    it 'allows school_admin from the same school' do
      policy = described_class.new(school_admin, batch)
      expect(policy.new?).to be true
    end

    it 'denies school_admin from different school' do
      policy = described_class.new(other_school_admin, batch)
      expect(policy.new?).to be false
    end

    it 'denies admin' do
      policy = described_class.new(admin, batch)
      expect(policy.new?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, batch)
      expect(policy.new?).to be false
    end
  end

  describe '#update?' do
    it 'allows school_admin from the same school' do
      policy = described_class.new(school_admin, batch)
      expect(policy.update?).to be true
    end

    it 'denies school_admin from different school' do
      policy = described_class.new(other_school_admin, batch)
      expect(policy.update?).to be false
    end

    it 'denies admin' do
      policy = described_class.new(admin, batch)
      expect(policy.update?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, batch)
      expect(policy.update?).to be false
    end
  end

  describe '#edit?' do
    it 'allows school_admin from the same school' do
      policy = described_class.new(school_admin, batch)
      expect(policy.edit?).to be true
    end

    it 'denies school_admin from different school' do
      policy = described_class.new(other_school_admin, batch)
      expect(policy.edit?).to be false
    end

    it 'denies admin' do
      policy = described_class.new(admin, batch)
      expect(policy.edit?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, batch)
      expect(policy.edit?).to be false
    end
  end

  describe '#destroy?' do
    it 'allows school_admin from the same school' do
      policy = described_class.new(school_admin, batch)
      expect(policy.destroy?).to be true
    end

    it 'denies school_admin from different school' do
      policy = described_class.new(other_school_admin, batch)
      expect(policy.destroy?).to be false
    end

    it 'denies admin' do
      policy = described_class.new(admin, batch)
      expect(policy.destroy?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, batch)
      expect(policy.destroy?).to be false
    end
  end

  describe '#add_student?' do
    it 'allows school_admin from the same school' do
      policy = described_class.new(school_admin, batch)
      expect(policy.add_student?).to be true
    end

    it 'denies school_admin from different school' do
      policy = described_class.new(other_school_admin, batch)
      expect(policy.add_student?).to be false
    end

    it 'denies admin' do
      policy = described_class.new(admin, batch)
      expect(policy.add_student?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, batch)
      expect(policy.add_student?).to be false
    end
  end
end
