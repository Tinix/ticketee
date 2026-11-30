# frozen_string_literal: true

class Project < ApplicationRecord
  # Associations
  has_many :tickets, dependent: :destroy

  # Validations
  validates :name, presence: true
end
