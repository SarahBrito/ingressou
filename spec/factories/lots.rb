FactoryBot.define do
  factory :lot do
    price_cents { Faker::Number.between(from: 1000, to: 10000) }
    starts_on { Faker::Time.forward(days: 5) }
    ends_on { Faker::Time.forward(days: 10) }
    status { "inactive" }
    event
  end
end
