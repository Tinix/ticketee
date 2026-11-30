# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Ticket, type: :model do
  let(:project) { FactoryBot.create(:project) }

  it 'gets the default state when created' do
    default = FactoryBot.create(:state, name: 'New', default: true)
    ticket = FactoryBot.create(:ticket, project: project)
    expect(ticket.state).to eq default
  end

  describe '#tag_names=' do
    it 'builds tags from a comma-separated list, ignoring blanks and duplicates' do
      ticket = FactoryBot.build(:ticket, project: project)
      ticket.tag_names = 'browser, visual testing,, browser '
      expect(ticket.tags.map(&:name)).to eq ['browser', 'visual testing']
    end

    it 'reuses existing tags' do
      existing = FactoryBot.create(:tag, name: 'browser')
      ticket = FactoryBot.build(:ticket, project: project)
      ticket.tag_names = 'browser'
      expect(ticket.tags).to eq [existing]
    end

    it 'accepts nil' do
      ticket = FactoryBot.build(:ticket, project: project)
      ticket.tag_names = nil
      expect(ticket.tags).to be_empty
    end
  end
end
