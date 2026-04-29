require "rails_helper"

RSpec.describe "Api::V1::Health", type: :request do
  describe "GET /api/v1/health" do
    context "when all services are up" do
      before do
        allow(ActiveRecord::Base.connection).to receive(:execute).and_return(true)
        allow(Sidekiq).to receive(:redis).and_yield(double(call: "PONG"))
        stub_request(:get, "http://localhost:5001/health").to_return(status: 200)
        stub_request(:get, "http://localhost:11434/api/tags").to_return(status: 200)
      end

      it "returns 200 with healthy status" do
        get "/api/v1/health", as: :json
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body)["status"]).to eq("healthy")
      end
    end

    context "when a service is down" do
      before do
        allow(ActiveRecord::Base.connection).to receive(:execute).and_return(true)
        allow(Sidekiq).to receive(:redis).and_raise(Redis::CannotConnectError)
        stub_request(:get, "http://localhost:5001/health").to_return(status: 200)
        stub_request(:get, "http://localhost:11434/api/tags").to_return(status: 200)
      end

      it "returns 503 with degraded status" do
        get "/api/v1/health", as: :json
        expect(response).to have_http_status(:service_unavailable)
        expect(JSON.parse(response.body)["status"]).to eq("degraded")
      end
    end
  end
end
