# frozen_string_literal: true

class State < ApplicationRecord
  validates :name, presence: true

  def self.default
    find_by(default: true)
  end

  def to_s
    name
  end

  def make_default!
    transaction do
      State.where(default: true).where.not(id: id).update_all(default: false)
      update!(default: true)
    end
  end
end
