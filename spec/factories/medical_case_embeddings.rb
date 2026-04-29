FactoryBot.define do
  factory :medical_case_embedding do
    association :medical_case
    embedding { Array.new(768) { rand } }
  end
end
