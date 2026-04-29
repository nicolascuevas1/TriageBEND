class MedicalCase < ApplicationRecord
  has_one :medical_case_embedding, dependent: :destroy

  validates :symptom_group, :diagnosis, :urgency_score, :recommendation, :embedding_text, presence: true
  validates :urgency_score, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 10 }
end
