FactoryBot.define do
  factory :event do
    title { Faker::Lorem.sentence(word_count: 3) }
    description { Faker::Lorem.paragraph }
    starts_at { Faker::Time.forward(days: 10, period: :morning) }
    ends_at { Faker::Time.forward(days: 15, period: :evening) }
    tickets_quantity { 20 }
    status { "draft" }
    category
    producer
    address

    trait :with_lot do
      after(:create) do |event|
        create(:lot, event: event)
      end
    end
  end
end
