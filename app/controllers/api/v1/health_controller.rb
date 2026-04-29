module Api
  module V1
    class HealthController < ApplicationController
      def show
        checks = {
          database:   db_healthy?,
          redis:      redis_healthy?,
          embeddings: embeddings_healthy?,
          ollama:     ollama_healthy?
        }
        status = checks.values.all? ? :ok : :service_unavailable
        render json: { status: status == :ok ? "healthy" : "degraded", checks: checks }, status: status
      end

      private

      def db_healthy?
        ActiveRecord::Base.connection.execute("SELECT 1")
        true
      rescue StandardError
        false
      end

      def redis_healthy?
        Sidekiq.redis { |c| c.call("PING") == "PONG" }
      rescue StandardError
        false
      end

      def embeddings_healthy?
        url = ENV.fetch("EMBEDDINGS_SERVICE_URL", "http://localhost:5001")
        Net::HTTP.get_response(URI("#{url}/health")).is_a?(Net::HTTPSuccess)
      rescue StandardError
        false
      end

      def ollama_healthy?
        url = ENV.fetch("OLLAMA_URL", "http://localhost:11434")
        Net::HTTP.get_response(URI("#{url}/api/tags")).is_a?(Net::HTTPSuccess)
      rescue StandardError
        false
      end
    end
  end
end
