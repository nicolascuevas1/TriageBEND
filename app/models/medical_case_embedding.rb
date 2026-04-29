class MedicalCaseEmbedding < ApplicationRecord
  belongs_to :medical_case

  has_neighbors :embedding

  validates :embedding, presence: true
end
