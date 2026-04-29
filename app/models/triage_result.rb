class TriageResult < ApplicationRecord
  CATEGORIES = %w[CRÍTICO ALTO MODERADO BAJO].freeze
  RESULT_LEVELS = %w[emergency urgency medicalConsult selfCare].freeze

  before_validation(on: :create) { self.request_id ||= SecureRandom.uuid }

  validates :request_id, presence: true, uniqueness: true
  validates :urgency_score, numericality: { allow_nil: true }
  validates :category, inclusion: { in: CATEGORIES }, allow_nil: true
  validates :result_level, inclusion: { in: RESULT_LEVELS }, allow_nil: true
end
