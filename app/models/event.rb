class Event < ApplicationRecord
  belongs_to :category
  belongs_to :address
  belongs_to :producer
  accepts_nested_attributes_for :address

  before_validation :set_default_status, on: :create

  validates :title, presence: true
  validates :starts_at, presence: true
  validates :ends_at, presence: true

  enum :status, {
    draft: "draft",
    published: "published",
    canceled: "canceled",
    finished: "finished"
  }

  private

  def set_default_status
    self.status ||= "draft"
  end
end
