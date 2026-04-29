require "rails_helper"

RSpec.describe "Api::V1::Triages", type: :request do
  let(:vector) { Array.new(768) { rand } }
  let(:similar_cases) do
    [{ diagnosis: "Infarto", urgency_score: 9.5, similarity: 0.95, characteristics: [], risk_factors: [] }]
  end

  before do
    allow(EmbeddingsService).to receive(:embed).and_return(vector)
    allow(VectorSearchService).to receive(:search).and_return(similar_cases)
    allow(OllamaService).to receive(:explain).and_return("Explicación generada.")
  end

  describe "POST /api/v1/triages" do
    let(:valid_params) do
      {
        symptom_locations: ["chest"],
        pain_characteristics: { intensity: 9, type: "opresivo" },
        additional_symptoms: ["sudor_frio"],
        patient_info: { age: 55, sex: "male", conditions: ["Hipertensión"] }
      }
    end

    context "with valid params" do
      it "returns 201 and creates a triage result" do
        post "/api/v1/triages", params: valid_params, as: :json
        expect(response).to have_http_status(:created)
        json = JSON.parse(response.body)
        expect(json).to include("urgency_score", "category", "result_level", "action",
                                "llm_explanation", "disclaimer", "request_id")
      end

      it "persists the result in the database" do
        expect {
          post "/api/v1/triages", params: valid_params, as: :json
        }.to change(TriageResult, :count).by(1)
      end
    end

    context "when embeddings service is unavailable" do
      before { allow(EmbeddingsService).to receive(:embed).and_raise(EmbeddingsService::ServiceUnavailableError, "down") }

      it "returns 503" do
        post "/api/v1/triages", params: valid_params, as: :json
        expect(response).to have_http_status(:service_unavailable)
      end
    end

    context "with empty params (no symptoms provided)" do
      it "returns 201 with a valid category" do
        post "/api/v1/triages", params: {}, as: :json
        expect(response).to have_http_status(:created)
        expect(JSON.parse(response.body)["category"]).to be_in(%w[CRÍTICO ALTO MODERADO BAJO])
      end
    end
  end

  describe "GET /api/v1/triages/:id" do
    let(:triage) { create(:triage_result) }

    it "returns 200 with triage data" do
      get "/api/v1/triages/#{triage.request_id}", as: :json
      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json["request_id"]).to eq(triage.request_id)
    end

    it "returns 404 for unknown request_id" do
      get "/api/v1/triages/00000000-0000-0000-0000-000000000000", as: :json
      expect(response).to have_http_status(:not_found)
    end
  end
end
