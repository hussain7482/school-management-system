FactoryBot.define do
  factory :batch do
    name { "Test Batch" }
    start_date { Date.today }
    end_date { Date.today + 3.months }
    association :course
  end
end
