FactoryBot.define do
  factory :order do
    status { "pending" }
    amount_cents { Faker::Number.between(from: 5000, to: 10000) }
    quantity { Faker::Number.between(from: 1, to: 5) }
    event
  end
end
