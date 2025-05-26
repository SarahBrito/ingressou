class Order < ApplicationRecord
  has_one :lot
  has_one :event

  monetize :amount_cents, as: :amount, with_model_currency: :currency
  enum :status, { pending: "pending", paid: "paid" }, default: "pending"
end
