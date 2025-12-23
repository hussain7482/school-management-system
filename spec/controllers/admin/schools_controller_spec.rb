require 'rails_helper'

RSpec.describe Admin::SchoolsController, type: :controller do
  let(:admin) { create(:user, :admin) }

  before do
    sign_in admin, scope: :user
  end

  describe 'GET #index' do
    it 'returns a successful response' do
      get(:index)
      expect(response).to be_successful
    end
  end

  describe 'POST #create' do
    context 'with valid parameters' do
      it 'creates a new school' do
        expect {
          post(:create, params: { school: { name: 'New School', address: '123 Main St' } })
        }.to change(School, :count).by(1)
      end
    end
  end

  describe 'PATCH #update' do
    let(:school) { create(:school) }

    it 'updates the school' do
      put(:update, params: { id: school.id, school: { name: 'Updated School' } })
      school.reload
      expect(school.name).to eq('Updated School')
    end
  end

  describe 'DELETE #destroy' do
    let!(:school) { create(:school) }

    it 'destroys the school' do
      expect {
        delete(:destroy, params: { id: school.id })
      }.to change(School, :count).by(-1)
    end
  end
end
