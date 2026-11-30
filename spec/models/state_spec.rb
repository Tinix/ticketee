# frozen_string_literal: true

require 'rails_helper'

RSpec.describe State, type: :model do
  it 'uses its name as string representation' do
    expect(State.new(name: 'Open').to_s).to eq 'Open'
  end

  describe '#make_default!' do
    it 'leaves exactly one default state' do
      old_default = FactoryBot.create(:state, name: 'New', default: true)
      state = FactoryBot.create(:state, name: 'Open')

      state.make_default!

      expect(State.default).to eq state
      expect(old_default.reload).not_to be_default
      expect(State.where(default: true).count).to eq 1
    end
  end
end
