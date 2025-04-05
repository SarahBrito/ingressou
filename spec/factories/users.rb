FactoryBot.define do
  factory :user do
    email { Faker::Internet.email }
    password { "secret" }

    trait :with_producer do
      after(:create) do |user|
        create(:producer, user: user)
      end
    end
  end
end
