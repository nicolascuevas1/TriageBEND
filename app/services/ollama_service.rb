class OllamaService
  OLLAMA_URL   = ENV.fetch("OLLAMA_URL", "http://localhost:11434")
  MODEL        = ENV.fetch("OLLAMA_MODEL", "mistral")
  TIMEOUT      = 30
  FALLBACK_MSG = "Basado en los síntomas reportados, se recomienda seguir las indicaciones " \
                 "del nivel de urgencia asignado y consultar con un profesional de salud."

  def self.explain(context)
    new.explain(context)
  end

  def explain(context)
    uri  = URI("#{OLLAMA_URL}/api/generate")
    http = Net::HTTP.new(uri.host, uri.port)
    http.open_timeout = 5
    http.read_timeout = TIMEOUT

    body = { model: MODEL, prompt: build_prompt(context), stream: false }.to_json
    response = http.post(uri.path, body, "Content-Type" => "application/json")

    return FALLBACK_MSG unless response.is_a?(Net::HTTPSuccess)

    JSON.parse(response.body).fetch("response", FALLBACK_MSG).strip
  rescue Errno::ECONNREFUSED, Net::ReadTimeout, Net::OpenTimeout, JSON::ParserError
    FALLBACK_MSG
  end

  private

  def build_prompt(context)
    <<~PROMPT
      Eres un asistente médico de triage. En 2-3 líneas, explica en español por qué los síntomas descritos corresponden a urgencia #{context[:category]}.
      Síntomas: #{Array(context[:symptoms]).join(", ")}.
      Diagnósticos similares: #{Array(context[:similar_diagnoses]).join(", ")}.
      Responde de forma clara, concisa y sin alarmismo innecesario.
    PROMPT
  end
end
