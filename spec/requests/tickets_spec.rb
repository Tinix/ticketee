# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Tickets', type: :request do
  let(:project) { FactoryBot.create(:project) }
  let(:ticket_params) { { ticket: { name: 'A ticket', description: 'A long enough description' } } }

  it 'requires a signed-in user to create tickets' do
    expect { post project_tickets_path(project), params: ticket_params }.not_to change(Ticket, :count)
    expect(response).to redirect_to(new_user_session_path)
  end

  it 'creates a ticket without tags' do
    login_as(FactoryBot.create(:user))

    expect { post project_tickets_path(project), params: ticket_params }.to change(Ticket, :count).by(1)
    expect(Ticket.last.tags).to be_empty
  end
end
