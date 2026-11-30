# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Tag, type: :model do
  it 'requires a unique name' do
    FactoryBot.create(:tag, name: 'browser')
    tag = Tag.new(name: 'browser')
    expect(tag).not_to be_valid
  end
end
