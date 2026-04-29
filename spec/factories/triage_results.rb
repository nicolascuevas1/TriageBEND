FactoryBot.define do
  factory :triage_result do
    symptom_locations { %w[chest] }
    pain_characteristics { { "intensity" => 8, "type" => "opresivo" } }
    additional_symptoms { %w[sudor_frio] }
    patient_info { { "age" => 55, "sex" => "male", "conditions" => ["Hipertensión"] } }
    urgency_score { 9.2 }
    category { "CRÍTICO" }
    result_level { "emergency" }
    action { "LLAMAR AMBULANCIA" }
    similar_cases { [{ "diagnosis" => "Infarto", "similarity" => 0.95 }] }
    llm_explanation { "Los síntomas indican posible infarto. Llame al SAMU inmediatamente." }
    disclaimer { TriageService::DISCLAIMER }

    trait :low do
      urgency_score { 1.5 }
      category { "BAJO" }
      result_level { "selfCare" }
      action { "Monitorea" }
    end
  end
end
