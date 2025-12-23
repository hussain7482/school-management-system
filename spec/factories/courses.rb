FactoryBot.define do
  factory :course do
    name { "Test Course" }
    description { "Test Course Description" }
    association :school
  end
end
