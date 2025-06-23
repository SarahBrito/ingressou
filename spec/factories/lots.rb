FactoryBot.define do
  factory :lot do
    price_cents { Faker::Number.between(from: 1000, to: 10000) }
    starts_on { Faker::Time.forward(days: 5) }
    ends_on { starts_on + rand(1..5).days }
    status { "inactive" }
    event
  end
end
