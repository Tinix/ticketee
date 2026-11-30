# frozen_string_literal: true

class Ticket < ApplicationRecord
  has_many_attached :attachments

  # Associations
  has_many :comments, dependent: :destroy
  has_and_belongs_to_many :tags
  belongs_to :project
  belongs_to :author, class_name: 'User'
  belongs_to :state, optional: true

  has_and_belongs_to_many :watchers,
                          join_table: 'ticket_watchers',
                          class_name: 'User'

  # Validations
  validates :name, presence: true
  validates :description, presence: true, length: { minimum: 10, maximum: 1000 }

  before_create :assign_default_state

  def tag_names=(names)
    self.tags = names.to_s.split(',').map(&:strip).reject(&:blank?).uniq.map do |name|
      Tag.find_or_initialize_by(name: name)
    end
  end

  private

  def assign_default_state
    self.state ||= State.default
  end
end
