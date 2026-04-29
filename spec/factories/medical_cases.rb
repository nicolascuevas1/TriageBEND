FactoryBot.define do
  factory :medical_case do
    symptom_group { "cardiologia" }
    diagnosis { "Infarto agudo de miocardio" }
    urgency_score { 9.5 }
    recommendation { "Llame al SAMU 131 inmediatamente." }
    characteristics { %w[opresivo irradiado_brazo] }
    additional_symptoms { %w[sudor_frio nauseas] }
    risk_factors { %w[hipertension diabetes] }
    embedding_text { "Dolor opresivo en pecho irradiado a brazo izquierdo con sudor frío" }

    trait :low_urgency do
      diagnosis { "Resfriado común" }
      urgency_score { 1.0 }
      symptom_group { "respiratorio" }
      characteristics { %w[congestion_nasal] }
      additional_symptoms { %w[fiebre] }
      risk_factors { [] }
      embedding_text { "Congestión nasal con fiebre leve" }
    end
  end
end
