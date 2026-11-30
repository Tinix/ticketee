# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Comment, type: :model do
  let(:ticket) { FactoryBot.create(:ticket, project: FactoryBot.create(:project)) }
  let(:open) { FactoryBot.create(:state, name: 'Open') }

  it 'requires text' do
    comment = Comment.new(ticket: ticket, author: ticket.author)
    expect(comment).not_to be_valid
    expect(comment.errors[:text]).to include "can't be blank"
  end

  it "updates the ticket's state" do
    Comment.create!(ticket: ticket, author: ticket.author, text: 'Opening', state: open)
    expect(ticket.reload.state).to eq open
  end

  it "keeps the ticket's state when the comment has none" do
    ticket.update!(state: open)
    Comment.create!(ticket: ticket, author: ticket.author, text: 'Just a note')
    expect(ticket.reload.state).to eq open
  end
end
