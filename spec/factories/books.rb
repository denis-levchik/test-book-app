FactoryBot.define do
  factory :book do
    author { Faker::Book.author }
    name { Faker::Book.title }
    year { Faker::Number.between(from: 1900, to: 2025) }
  end
end
