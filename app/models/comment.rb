# frozen_string_literal: true

class Comment < ApplicationRecord
  # Associations
  belongs_to :ticket
  belongs_to :author, class_name: 'User'
  belongs_to :state, optional: true

  # Validations
  validates :text, presence: true

  scope :persisted, -> { where.not(id: nil) }
  scope :ordered, -> { order(created_at: :asc) }

  after_create :set_ticket_state

  private

  def set_ticket_state
    return if state.nil? || ticket.state == state

    ticket.update!(state: state)
  end
end
