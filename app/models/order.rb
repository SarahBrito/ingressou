class Order < ApplicationRecord
  belongs_to :event
  has_one :lot
  has_many :tickets, dependent: :destroy

  monetize :amount_cents, as: :amount, with_model_currency: :currency
  enum :status, { pending: "pending", paid: "paid" }, default: "pending"

  before_validation :set_amount
  after_create :generate_tickets
  after_update :update_event_status, if: -> { saved_change_to_status? && paid? }

  validate :quantity_cannot_exceed_tickets_available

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

  def update_event_status
    event.update_status_if_sold_out!
  end

  def quantity_cannot_exceed_tickets_available
    return unless event && quantity.present?

    if quantity > event.tickets_available
      errors.add(:quantity, "maior que a quantidade de ingressos disponíveis")
    end
  end
end
