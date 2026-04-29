class TriageResultSerializer
  def initialize(triage_result)
    @r = triage_result
  end

  def as_json
    {
      request_id:      @r.request_id,
      urgency_score:   @r.urgency_score.to_f,
      category:        @r.category,
      result_level:    @r.result_level,
      action:          @r.action,
      similar_cases:   @r.similar_cases,
      llm_explanation: @r.llm_explanation,
      disclaimer:      @r.disclaimer,
      created_at:      @r.created_at.iso8601
    }
  end
end
