module Api
  module V1
    class TriagesController < ApplicationController
      wrap_parameters false

      def create
        result = TriageService.perform(triage_params)
        render json: result, status: :created
      end

      def show
        triage = TriageResult.find_by!(request_id: params[:id])
        render json: TriageResultSerializer.new(triage).as_json
      end

      private

      def triage_params
        params.permit(
          symptom_locations: [],
          additional_symptoms: [],
          pain_characteristics: [:intensity, :type, :duration],
          patient_info: [:age, :gender, :sex, :weight, :name, :preferred_clinic,
                         comorbidities: [], conditions: []]
        )
      end
    end
  end
end
