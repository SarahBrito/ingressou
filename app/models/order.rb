class Order < ApplicationRecord
  belongs_to :event
  has_one :lot
  has_many :tickets, dependent: :destroy

  monetize :amount_cents, as: :amount, with_model_currency: :currency
  enum :status, { pending: "pending", paid: "paid" }, default: "pending"

  before_validation :set_amount
  after_create :generate_tickets

  def set_amount
    self.amount = lot.price * (quantity > 0 ? quantity : 1) if lot.present?
  end

  private

  def generate_tickets
    quantity.times do
      self.tickets.create!(lot: lot)
    end
  end

  def lot
    event&.lots&.find_by(status: :active)
  end
end
