# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Comments', type: :request do
  let(:ticket) { FactoryBot.create(:ticket, project: FactoryBot.create(:project)) }

  it 'requires a signed-in user' do
    expect do
      post ticket_comments_path(ticket), params: { comment: { text: 'Hello' } }
    end.not_to change(Comment, :count)
    expect(response).to redirect_to(new_user_session_path)
  end

  it 'subscribes the comment author to the ticket' do
    commenter = FactoryBot.create(:user)
    login_as(commenter)

    post ticket_comments_path(ticket), params: { comment: { text: 'Hello' } }

    expect(response).to redirect_to(project_ticket_path(ticket.project, ticket))
    expect(ticket.watchers).to include(commenter)
  end
end
