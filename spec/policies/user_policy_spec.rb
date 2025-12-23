require 'rails_helper'

RSpec.describe UserPolicy, type: :policy do
  subject { described_class }

  let(:admin) { create(:user, :admin) }
  let(:school_admin) { create(:user, :school_admin) }
  let(:student) { create(:user, :student) }
  let(:school_admin_user) { build(:user, role: :school_admin) }
  let(:student_user) { build(:user, role: :student) }

  describe '#index?' do
    it 'allows admin' do
      policy = described_class.new(admin, User)
      expect(policy.index?).to be true
    end

    it 'denies school_admin' do
      policy = described_class.new(school_admin, User)
      expect(policy.index?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, User)
      expect(policy.index?).to be false
    end
  end

  describe '#create?' do
    it 'allows admin to create school_admin' do
      policy = described_class.new(admin, school_admin_user)
      expect(policy.create?).to be true
    end

    it 'denies admin to create student' do
      policy = described_class.new(admin, student_user)
      expect(policy.create?).to be false
    end

    it 'denies school_admin' do
      policy = described_class.new(school_admin, school_admin_user)
      expect(policy.create?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, school_admin_user)
      expect(policy.create?).to be false
    end
  end

  describe '#new?' do
    it 'allows admin to create school_admin' do
      policy = described_class.new(admin, school_admin_user)
      expect(policy.new?).to be true
    end

    it 'denies admin to create student' do
      policy = described_class.new(admin, student_user)
      expect(policy.new?).to be false
    end

    it 'denies school_admin' do
      policy = described_class.new(school_admin, school_admin_user)
      expect(policy.new?).to be false
    end

    it 'denies student' do
      policy = described_class.new(student, school_admin_user)
      expect(policy.new?).to be false
    end
  end
end
