class Ticket < ApplicationRecord
  belongs_to :lot
  belongs_to :order

  before_create :generate_code

  private

  def generate_code
    event_initial = order.event.title[0].upcase rescue "X"
    chars = ("A".."Z").to_a + ("0".."9").to_a
    random_part = Array.new(7) { chars.sample }.join
    self.code = "#{event_initial}-#{random_part[0..3]}-#{random_part[4..6]}"
  end
end

# == Schema Information
#
# Table name: tickets
#
#  id         :integer          not null, primary key
#  lot_id     :integer          not null
#  order_id   :integer          not null
#  code       :string           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_tickets_on_lot_id    (lot_id)
#  index_tickets_on_order_id  (order_id)
#
