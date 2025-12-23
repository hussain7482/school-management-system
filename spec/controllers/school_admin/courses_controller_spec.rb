require 'rails_helper'

RSpec.describe SchoolAdmin::CoursesController, type: :controller do
  let(:school) { create(:school) }
  let(:school_admin) { create(:user, :school_admin, school: school) }
  let(:course) { create(:course, school: school) }

  before do
    sign_in school_admin, scope: :user
  end

  describe 'GET #index' do
    it 'returns a successful response' do
      get :index
      expect(response).to be_successful
    end
  end

  describe 'GET #show' do
    it 'returns a successful response' do
      process :show, method: :get, params: { id: course.id }
      expect(response).to be_successful
    end
  end

  describe 'POST #create' do
    context 'with valid parameters' do
      it 'creates a new course' do
        expect {
          post :create, params: { course: { name: 'New Course', description: 'Description' } }
        }.to change(Course, :count).by(1)
      end
    end
  end

  describe 'PATCH #update' do
    it 'updates the course' do
      put :update, params: { id: course.id, course: { name: 'Updated Course' } }
      course.reload
      expect(course.name).to eq('Updated Course')
    end
  end

  describe 'DELETE #destroy' do
    let!(:course_to_delete) { create(:course, school: school) }

    it 'destroys the course' do
      expect {
        delete :destroy, params: { id: course_to_delete.id }
      }.to change(Course, :count).by(-1)
    end
  end
end
