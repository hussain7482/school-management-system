require 'rails_helper'

RSpec.describe SchoolPolicy, type: :policy do
  subject { described_class }

  let(:school) { create(:school) }
  let(:admin) { create(:user, :admin) }
  let(:school_admin) { create(:user, :school_admin, school: school) }
  let(:other_school) { create(:school) }
  let(:other_school_admin) { create(:user, :school_admin, school: other_school) }
  let(:student) { create(:user, :student, school: school) }

  describe '#index?' do
    it 'allows admin' do
      policy = described_class.new(admin, School)
      expect(policy.index?).to be true
    end

    it 'denies school_admin' do
      policy = described_class.new(school_admin, School)
      expect(policy.index?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, School)
      expect(policy.index?).to be false
    end
  end

  describe '#show?' do
    it 'allows admin' do
      policy = described_class.new(admin, school)
      expect(policy.show?).to be true
    end

    it 'denies school_admin' do
      policy = described_class.new(school_admin, school)
      expect(policy.show?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, school)
      expect(policy.show?).to be false
    end
  end

  describe '#create?' do
    it 'allows admin' do
      policy = described_class.new(admin, School)
      expect(policy.create?).to be true
    end

    it 'denies school_admin' do
      policy = described_class.new(school_admin, School)
      expect(policy.create?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, School)
      expect(policy.create?).to be false
    end
  end

  describe '#new?' do
    it 'allows admin' do
      policy = described_class.new(admin, School)
      expect(policy.new?).to be true
    end

    it 'denies school_admin' do
      policy = described_class.new(school_admin, School)
      expect(policy.new?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, School)
      expect(policy.new?).to be false
    end
  end

  describe '#update?' do
    it 'allows admin' do
      policy = described_class.new(admin, school)
      expect(policy.update?).to be true
    end

    it 'allows school_admin for their own school' do
      policy = described_class.new(school_admin, school)
      expect(policy.update?).to be true
    end

    it 'denies school_admin for other schools' do
      policy = described_class.new(school_admin, other_school)
      expect(policy.update?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, school)
      expect(policy.update?).to be false
    end
  end

  describe '#edit?' do
    it 'allows admin' do
      policy = described_class.new(admin, school)
      expect(policy.edit?).to be true
    end

    it 'allows school_admin for their own school' do
      policy = described_class.new(school_admin, school)
      expect(policy.edit?).to be true
    end

    it 'denies school_admin for other schools' do
      policy = described_class.new(school_admin, other_school)
      expect(policy.edit?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, school)
      expect(policy.edit?).to be false
    end
  end

  describe '#destroy?' do
    it 'allows admin' do
      policy = described_class.new(admin, school)
      expect(policy.destroy?).to be true
    end

    it 'denies school_admin' do
      policy = described_class.new(school_admin, school)
      expect(policy.destroy?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, school)
      expect(policy.destroy?).to be false
    end
  end
end
