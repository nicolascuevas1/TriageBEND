class TriageService
  SYMPTOM_BOOSTS = {
    "dolor_pecho"           => 3.0,
    "chest"                 => 3.0,
    "dificultad_respirar"   => 2.5,
    "perdida_conciencia"    => 3.0,
    "paralisis"             => 2.5,
    "sangrado_severo"       => 2.0,
    "confusion"             => 1.5,
    "vomito_sangre"         => 2.0,
    "sudor_frio"            => 1.0,
    "nauseas"               => 0.5,
    "fiebre_alta"           => 0.8,
    "convulsiones"          => 2.5,
    "rigidez_nuca"          => 2.0,
    "vision_borrosa"        => 1.0,
    "dificultad_habla"      => 2.0,
    "palpitaciones"         => 0.8,
    "hinchazón"             => 0.5,
    "urticaria"             => 0.5
  }.freeze

  COMORBIDITY_BOOSTS = {
    "hipertension"      => 0.4,
    "hipertensión"      => 0.4,
    "diabetes"          => 0.4,
    "cardiopatia"       => 0.5,
    "cardiopatía"       => 0.5,
    "epoc"              => 0.4,
    "asma / epoc"       => 0.4,
    "cancer"            => 0.5,
    "cáncer"            => 0.5,
    "insuficiencia_renal" => 0.4,
    "enfermedad renal"  => 0.4,
    "obesidad"          => 0.3,
    "epilepsia"         => 0.3,
    "hipotiroidismo"    => 0.2,
    "artritis"          => 0.2,
    "depresión / ansiedad" => 0.2
  }.freeze

  CATEGORIES = [
    [8.5..Float::INFINITY, "CRÍTICO",  "emergency",       "LLAMAR AMBULANCIA"],
    [7.0..8.499,           "ALTO",     "urgency",         "Consulta hoy"],
    [4.0..6.999,           "MODERADO", "medicalConsult",  "Esta semana"],
    [0..3.999,             "BAJO",     "selfCare",        "Monitorea"]
  ].freeze

  DISCLAIMER = "Este resultado es orientativo y no reemplaza la evaluación de un profesional de salud. " \
               "En caso de duda, consulte a un médico o llame al servicio de emergencias (SAMU 131)."

  def self.perform(params)
    new(params).perform
  end

  def initialize(params)
    @symptom_locations    = Array(params[:symptom_locations])
    @pain_characteristics = (params[:pain_characteristics] || {}).to_h
    @additional_symptoms  = Array(params[:additional_symptoms])
    @patient_info         = (params[:patient_info] || {}).to_h
  end

  def perform
    embedding_text = build_embedding_text
    vector         = EmbeddingsService.embed(embedding_text)
    similar_cases  = VectorSearchService.search(vector)
    base_score     = similar_cases.first&.dig(:urgency_score)&.to_f || 5.0
    final_score    = calculate_score(base_score)
    category, result_level, action = categorize(final_score)

    explanation = OllamaService.explain(
      category:          category,
      symptoms:          @symptom_locations + @additional_symptoms,
      similar_diagnoses: similar_cases.map { |c| c[:diagnosis] }
    )

    result = TriageResult.create!(
      symptom_locations:    @symptom_locations,
      pain_characteristics: @pain_characteristics,
      additional_symptoms:  @additional_symptoms,
      patient_info:         @patient_info,
      urgency_score:        final_score,
      category:             category,
      result_level:         result_level,
      action:               action,
      similar_cases:        similar_cases.map { |c| { diagnosis: c[:diagnosis], similarity: c[:similarity] } },
      llm_explanation:      explanation,
      disclaimer:           DISCLAIMER
    )

    TriageResultSerializer.new(result).as_json
  end

  private

  def build_embedding_text
    parts = []
    parts << "Localización: #{@symptom_locations.join(', ')}" if @symptom_locations.any?
    if @pain_characteristics.any?
      parts << "Características: #{@pain_characteristics.map { |k, v| "#{k}=#{v}" }.join(', ')}"
    end
    parts << "Síntomas adicionales: #{@additional_symptoms.join(', ')}" if @additional_symptoms.any?
    parts.join(". ")
  end

  def calculate_score(base)
    score = base
    all_symptoms = @symptom_locations + @additional_symptoms
    all_symptoms.each { |s| score += SYMPTOM_BOOSTS[s.to_s.downcase] || 0.0 }
    score += pain_intensity_boost
    score *= age_multiplier
    score += comorbidity_boost
    [score, 10.0].min.round(2)
  end

  def pain_intensity_boost
    intensity = @pain_characteristics["intensity"].to_i
    return 0.5 if intensity >= 8
    return 0.2 if intensity >= 5
    0.0
  end

  def age_multiplier
    age = @patient_info["age"].to_i
    age > 65 ? 1.3 : 1.0
  end

  def comorbidity_boost
    comorbidities = Array(@patient_info["comorbidities"] || @patient_info["conditions"])
                    .map(&:to_s).map(&:downcase)
    comorbidities.sum { |c| COMORBIDITY_BOOSTS[c] || 0.0 }
  end

  def categorize(score)
    CATEGORIES.each do |range, cat, level, act|
      return [cat, level, act] if range.cover?(score)
    end
    ["BAJO", "selfCare", "Monitorea"]
  end
end
