require 'rails_helper'

RSpec.describe Course, type: :model do
  describe 'validations' do
    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:school_id) }
  end

  describe 'associations' do
    it { should belong_to(:school) }
    it { should have_many(:batches).dependent(:destroy) }
  end
end
