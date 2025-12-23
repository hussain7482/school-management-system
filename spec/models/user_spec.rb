require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'validations' do
    it { should validate_presence_of(:email) }
    it { should validate_presence_of(:role) }
  end

  describe 'associations' do
    it { should belong_to(:school).optional }
    it { should have_many(:enrollments).dependent(:destroy) }
  end

  describe 'custom validations' do
    it 'requires school_id for school_admin' do
      user = build(:user, :school_admin, school: nil)
      expect(user).not_to be_valid
    end

    it 'requires school_id for student' do
      user = build(:user, :student, school: nil)
      expect(user).not_to be_valid
    end
  end
end
