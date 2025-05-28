FactoryBot.define do
  factory :order do
    status { "pending" }
    amount_cents { 7500 }
    quantity { 2 }
    event
  end
end
