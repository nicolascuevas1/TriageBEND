require "rails_helper"

RSpec.describe EmbeddingsService do
  let(:url) { "http://localhost:5001/embed" }
  let(:vector) { Array.new(768) { rand } }

  describe ".embed" do
    context "when service responds successfully" do
      before do
        stub_request(:post, url)
          .to_return(status: 200, body: { embedding: vector }.to_json,
                     headers: { "Content-Type" => "application/json" })
      end

      it "returns a 768-element array" do
        result = described_class.embed("dolor de pecho")
        expect(result.length).to eq(768)
      end
    end

    context "when service returns non-200" do
      before do
        stub_request(:post, url).to_return(status: 500, body: "error")
      end

      it "raises ServiceError" do
        expect { described_class.embed("text") }.to raise_error(EmbeddingsService::ServiceError)
      end
    end

    context "when connection is refused" do
      before do
        stub_request(:post, url).to_raise(Errno::ECONNREFUSED)
      end

      it "raises ServiceUnavailableError" do
        expect { described_class.embed("text") }.to raise_error(EmbeddingsService::ServiceUnavailableError)
      end
    end

    context "when request times out" do
      before do
        stub_request(:post, url).to_raise(Net::ReadTimeout)
      end

      it "raises ServiceUnavailableError" do
        expect { described_class.embed("text") }.to raise_error(EmbeddingsService::ServiceUnavailableError)
      end
    end
  end
end
