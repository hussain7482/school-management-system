require 'rails_helper'

RSpec.describe Batch, type: :model do
  describe 'validations' do
    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:start_date) }
    it { should validate_presence_of(:end_date) }
  end

  describe 'associations' do
    it { should belong_to(:course) }
    it { should have_many(:enrollments).dependent(:destroy) }
  end

  describe 'custom validations' do
    it 'validates that end_date is after start_date' do
      batch = build(:batch, start_date: Date.today, end_date: Date.today - 1.day)
      expect(batch).not_to be_valid
    end
  end
end
