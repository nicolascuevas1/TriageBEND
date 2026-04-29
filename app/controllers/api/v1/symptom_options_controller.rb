module Api
  module V1
    class SymptomOptionsController < ApplicationController
      SYMPTOM_OPTIONS = {
        locations: %w[head neck chest back abdomen leftArm rightArm leftLeg rightLeg general],
        pain_types: %w[opresivo punzante quemante sordo pulsátil cólico continuo intermitente],
        additional_symptoms: %w[
          sudor_frio nauseas vomito mareo fiebre_alta fiebre confusion
          dificultad_respirar palpitaciones vision_borrosa dificultad_habla
          rigidez_nuca urticaria hinchazón convulsiones sangrado_severo
        ],
        sex: %w[male female other],
        conditions: [
          "Diabetes", "Hipertensión", "Cardiopatía", "Asma / EPOC",
          "Epilepsia", "Enfermedad renal", "Obesidad",
          "Depresión / Ansiedad", "Hipotiroidismo", "Artritis"
        ],
        result_levels: %w[selfCare medicalConsult urgency emergency]
      }.freeze

      def index
        render json: SYMPTOM_OPTIONS
      end
    end
  end
end
