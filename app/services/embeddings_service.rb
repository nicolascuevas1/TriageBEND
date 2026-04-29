class EmbeddingsService
  EMBEDDINGS_URL = ENV.fetch("EMBEDDINGS_SERVICE_URL", "http://localhost:5001")
  TIMEOUT_SECONDS = 10

  class ServiceError < StandardError; end
  class ServiceUnavailableError < StandardError; end

  def self.embed(text)
    new.embed(text)
  end

  def embed(text)
    uri = URI("#{EMBEDDINGS_URL}/embed")
    http = Net::HTTP.new(uri.host, uri.port)
    http.open_timeout = TIMEOUT_SECONDS
    http.read_timeout = TIMEOUT_SECONDS

    response = http.post(uri.path, { text: text }.to_json, "Content-Type" => "application/json")

    raise ServiceError, "Embeddings service returned #{response.code}" unless response.is_a?(Net::HTTPSuccess)

    JSON.parse(response.body).fetch("embedding")
  rescue Errno::ECONNREFUSED, Net::ReadTimeout, Net::OpenTimeout => e
    raise ServiceUnavailableError, "Embeddings service unreachable: #{e.message}"
  end
end
