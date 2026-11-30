# frozen_string_literal: true

require 'rails_helper'

RSpec.describe User, type: :model do
  let(:user) { FactoryBot.create(:user) }

  it 'shows its role next to the email' do
    expect(user.to_s).to eq "#{user.email} (User)"
    expect(FactoryBot.build(:user, :admin, email: 'a@example.com').to_s).to eq 'a@example.com (Admin)'
  end

  it 'cannot sign in once archived' do
    user.archive!
    expect(user).not_to be_active_for_authentication
    expect(user.inactive_message).to eq :archived
    expect(User.active).not_to include(user)
  end
end
