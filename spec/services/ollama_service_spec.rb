require "rails_helper"

RSpec.describe OllamaService do
  let(:url) { "http://localhost:11434/api/generate" }
  let(:context) do
    { category: "CRÍTICO", symptoms: %w[chest sudor_frio], similar_diagnoses: ["Infarto"] }
  end

  describe ".explain" do
    context "when Ollama responds successfully" do
      before do
        stub_request(:post, url)
          .to_return(status: 200,
                     body: { response: "Los síntomas indican posible infarto." }.to_json,
                     headers: { "Content-Type" => "application/json" })
      end

      it "returns the explanation string" do
        result = described_class.explain(context)
        expect(result).to eq("Los síntomas indican posible infarto.")
      end
    end

    context "when connection is refused" do
      before { stub_request(:post, url).to_raise(Errno::ECONNREFUSED) }

      it "returns the fallback message without raising" do
        expect { described_class.explain(context) }.not_to raise_error
        expect(described_class.explain(context)).to eq(OllamaService::FALLBACK_MSG)
      end
    end

    context "when request times out" do
      before { stub_request(:post, url).to_raise(Net::ReadTimeout) }

      it "returns the fallback message" do
        expect(described_class.explain(context)).to eq(OllamaService::FALLBACK_MSG)
      end
    end

    context "when response JSON is malformed" do
      before { stub_request(:post, url).to_return(status: 200, body: "invalid json{{{") }

      it "returns the fallback message" do
        expect(described_class.explain(context)).to eq(OllamaService::FALLBACK_MSG)
      end
    end
  end
end
