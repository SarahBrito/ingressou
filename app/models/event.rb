class Event < ApplicationRecord
  belongs_to :category
  belongs_to :address
  belongs_to :producer
  accepts_nested_attributes_for :address

  validates :title, presence: true
  validates :starts_at, presence: true
  validates :ends_at, presence: true

  enum :status, {
    draft: "draft",
    published: "published",
    canceled: "canceled",
    finished: "finished"
  }, default: "draft"
end
