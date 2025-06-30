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
    finished: "finished",
    sold_out: "sold_out"
  }, default: "draft"

  scope :available, -> { published.where(ends_at: Time.current...).joins(:lots).merge(Lot.active) }

  def active_lot
    current_lot = lots.active.first

    return nil unless current_lot

    return current_lot if current_lot.ends_on >= Date.today

    next_lot = current_lot.children.order(:starts_on).first

    Lot.transaction do
      current_lot.update!(status: :inactive)
      next_lot&.update!(status: :active)
    end

    next_lot
  end

  def update_status_if_sold_out!
    update!(status: :sold_out) if tickets_available <= 0
  end

  def tickets_available
    tickets_quantity - tickets_sold
  end

  private

  def tickets_sold
    orders.where(status: :paid).sum(:quantity)
  end
end

# == Schema Information
#
# Table name: events
#
#  id               :integer          not null, primary key
#  title            :string           not null
#  description      :text
#  starts_at        :datetime         not null
#  ends_at          :datetime         not null
#  address_id       :integer
#  producer_id      :integer
#  category_id      :integer
#  status           :string
#  created_at       :datetime         not null
#  updated_at       :datetime         not null
#  tickets_quantity :integer          not null
#
# Indexes
#
#  index_events_on_address_id   (address_id)
#  index_events_on_category_id  (category_id)
#  index_events_on_producer_id  (producer_id)
#
