FactoryBot.define do
  factory :producer do
    name { Faker::Company.name }
    description { Faker::Lorem.paragraph }
    website { Faker::Internet.url }
    social_media { Faker::Internet.url }
    # user
  end
end
