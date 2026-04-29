require "rails_helper"

RSpec.describe TriageService do
  let(:vector) { Array.new(768) { rand } }
  let(:similar_cases) do
    [{ diagnosis: "Infarto", urgency_score: 9.5, similarity: 0.95, characteristics: [], risk_factors: [] }]
  end

  before do
    allow(EmbeddingsService).to receive(:embed).and_return(vector)
    allow(VectorSearchService).to receive(:search).and_return(similar_cases)
    allow(OllamaService).to receive(:explain).and_return("Explicación de prueba.")
  end

  describe ".perform" do
    context "with critical chest symptoms" do
      let(:params) do
        {
          symptom_locations: ["chest"],
          pain_characteristics: { "intensity" => 9, "type" => "opresivo" },
          additional_symptoms: ["sudor_frio"],
          patient_info: { "age" => 45, "sex" => "male" }
        }
      end

      it "returns CRÍTICO category" do
        result = described_class.perform(params)
        expect(result[:category]).to eq("CRÍTICO")
      end

      it "returns emergency result_level" do
        result = described_class.perform(params)
        expect(result[:result_level]).to eq("emergency")
      end

      it "persists a TriageResult record" do
        expect { described_class.perform(params) }.to change(TriageResult, :count).by(1)
      end
    end

    context "age multiplier for >65" do
      let(:params) do
        {
          symptom_locations: [],
          additional_symptoms: [],
          patient_info: { "age" => 70 }
        }
      end
      let(:similar_cases) do
        [{ diagnosis: "Angina", urgency_score: 5.0, similarity: 0.9, characteristics: [], risk_factors: [] }]
      end

      it "applies 1.3 multiplier to score" do
        result = described_class.perform(params)
        expect(result[:urgency_score]).to be_within(0.1).of(5.0 * 1.3)
      end
    end

    context "score is capped at 10.0" do
      let(:params) do
        {
          symptom_locations: %w[chest dolor_pecho dificultad_respirar perdida_conciencia],
          additional_symptoms: %w[sangrado_severo convulsiones confusion],
          patient_info: { "age" => 80, "conditions" => ["Cardiopatía", "Diabetes"] }
        }
      end
      let(:similar_cases) do
        [{ diagnosis: "Infarto", urgency_score: 9.8, similarity: 0.99, characteristics: [], risk_factors: [] }]
      end

      it "does not exceed 10.0" do
        result = described_class.perform(params)
        expect(result[:urgency_score]).to be <= 10.0
      end
    end

    context "with low urgency case" do
      let(:similar_cases) do
        [{ diagnosis: "Resfriado", urgency_score: 1.0, similarity: 0.8, characteristics: [], risk_factors: [] }]
      end
      let(:params) do
        {
          symptom_locations: ["head"],
          additional_symptoms: [],
          patient_info: { "age" => 30 }
        }
      end

      it "returns BAJO category" do
        result = described_class.perform(params)
        expect(result[:category]).to eq("BAJO")
        expect(result[:result_level]).to eq("selfCare")
      end
    end

    context "when no similar cases found" do
      let(:similar_cases) { [] }
      let(:params) { { symptom_locations: [], additional_symptoms: [], patient_info: {} } }

      it "uses 5.0 as base score and returns MODERADO" do
        result = described_class.perform(params)
        expect(result[:category]).to eq("MODERADO")
      end
    end

    it "includes required response fields" do
      result = described_class.perform(
        symptom_locations: ["chest"],
        additional_symptoms: [],
        patient_info: { "age" => 40 }
      )
      expect(result.keys).to include(:request_id, :urgency_score, :category, :result_level,
                                      :action, :similar_cases, :llm_explanation, :disclaimer)
    end
  end
end
