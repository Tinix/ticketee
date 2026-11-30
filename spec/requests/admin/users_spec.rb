# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Admin::Users', type: :request do
  let(:admin) { FactoryBot.create(:user, :admin) }

  describe 'GET /admin/users' do
    it 'returns http success for admins' do
      login_as(admin)
      get admin_users_path
      expect(response).to have_http_status(:success)
    end

    it 'redirects regular users away' do
      login_as(FactoryBot.create(:user))
      get admin_users_path
      expect(response).to redirect_to(root_path)
    end
  end

  describe 'PATCH /admin/users/:id' do
    let(:user) { FactoryBot.create(:user) }

    it 'keeps the current password when the field is left blank' do
      login_as(admin)
      patch admin_user_path(user), params: { user: { email: 'renamed@example.com', password: '' } }

      expect(response).to redirect_to(admin_users_path)
      expect(user.reload.email).to eq 'renamed@example.com'
      expect(user.valid_password?('password')).to be true
    end
  end
end
