require 'rails_helper'

RSpec.describe SchoolAdmin::BatchesController, type: :controller do
  let(:school) { create(:school) }
  let(:school_admin) { create(:user, :school_admin, school: school) }
  let(:course) { create(:course, school: school) }
  let(:batch) { create(:batch, course: course) }
  let(:student) { create(:user, :student, school: school) }

  before do
    sign_in school_admin, scope: :user
  end

  describe 'GET #index' do
    it 'returns a successful response' do
      process :index, method: :get, params: { course_id: course.id }
      expect(response).to be_successful
    end
  end

  describe 'GET #show' do
    it 'returns a successful response' do
      process :show, method: :get, params: { course_id: course.id, id: batch.id }
      expect(response).to be_successful
    end
  end

  describe 'POST #create' do
    context 'with valid parameters' do
      it 'creates a new batch' do
        expect {
          process :create, method: :post, params: {
            course_id: course.id,
            batch: {
              name: 'New Batch',
              start_date: Date.today,
              end_date: Date.today + 3.months
            }
          }
        }.to change(Batch, :count).by(1)
      end
    end
  end

  describe 'POST #add_student' do
    it 'creates an approved enrollment' do
      expect {
        process :add_student, method: :post, params: {
          course_id: course.id,
          id: batch.id,
          student_id: student.id
        }
      }.to change(Enrollment, :count).by(1)
    end
  end

  describe 'PATCH #update' do
    it 'updates the batch' do
      process :update, method: :put, params: {
        course_id: course.id,
        id: batch.id,
        batch: { name: 'Updated Batch' }
      }
      batch.reload
      expect(batch.name).to eq('Updated Batch')
    end
  end

  describe 'DELETE #destroy' do
    let!(:batch_to_delete) { create(:batch, course: course) }

    it 'destroys the batch' do
      expect {
        process :destroy, method: :delete, params: { course_id: course.id, id: batch_to_delete.id }
      }.to change(Batch, :count).by(-1)
    end
  end
end
