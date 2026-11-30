# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Admin::States', type: :request do
  let!(:current) { FactoryBot.create(:state, name: 'New', default: true) }
  let!(:other) { FactoryBot.create(:state, name: 'Open') }

  it 'is only available to admins' do
    login_as(FactoryBot.create(:user))
    get admin_states_path
    expect(response).to redirect_to(root_path)
  end

  it 'moves the default flag to the chosen state' do
    login_as(FactoryBot.create(:user, :admin))
    patch make_default_admin_state_path(other)

    expect(response).to redirect_to(admin_states_path)
    expect(other.reload).to be_default
    expect(current.reload).not_to be_default
  end
end
