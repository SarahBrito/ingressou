class Event < ApplicationRecord
  belongs_to :category
  belongs_to :address
  belongs_to :producer
  has_many :lots, inverse_of: :event, dependent: :destroy, autosave: true
  has_many :orders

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

# == Schema Information
#
# Table name: events
#
#  id          :integer          not null, primary key
#  title       :string           not null
#  description :text
#  starts_at   :datetime         not null
#  ends_at     :datetime         not null
#  address_id  :integer
#  producer_id :integer
#  category_id :integer
#  status      :string
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#
# Indexes
#
#  index_events_on_address_id   (address_id)
#  index_events_on_category_id  (category_id)
#  index_events_on_producer_id  (producer_id)
#
