class Order < ApplicationRecord
  belongs_to :event
  has_one :lot

  monetize :amount_cents, as: :amount, with_model_currency: :currency
  enum :status, { pending: "pending", paid: "paid" }, default: "pending"
end
