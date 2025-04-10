class Event < ApplicationRecord
  belongs_to :category
  belongs_to :address
  accepts_nested_attributes_for :address

  STATUSES = %w[
    draft
    published
    canceled
    finished
  ]

  before_validation :set_default_status, on: :create

  private

  def set_default_status
    self.status ||= "draft"
  end
end
