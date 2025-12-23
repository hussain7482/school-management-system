require 'rails_helper'

RSpec.describe Enrollment, type: :model do
  describe 'validations' do
    let(:batch) { create(:batch) }
    let(:student) { create(:user, :student) }

    it 'prevents duplicate enrollments' do
      create(:enrollment, batch: batch, student: student)
      duplicate = build(:enrollment, batch: batch, student: student)
      expect(duplicate).not_to be_valid
    end
  end

  describe 'associations' do
    it { should belong_to(:batch) }
    it { should belong_to(:student).class_name('User') }
  end

  describe 'enums' do
    it { should define_enum_for(:status).with_values(pending: 0, approved: 1, denied: 2) }
  end
end
