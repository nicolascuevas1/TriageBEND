class VectorSearchService
  TOP_K = 5

  def self.search(embedding_vector)
    new.search(embedding_vector)
  end

  def search(embedding_vector)
    MedicalCaseEmbedding
      .nearest_neighbors(:embedding, embedding_vector, distance: "cosine")
      .limit(TOP_K)
      .includes(:medical_case)
      .map do |emb|
        {
          diagnosis:       emb.medical_case.diagnosis,
          urgency_score:   emb.medical_case.urgency_score,
          similarity:      (1 - emb.neighbor_distance).round(4),
          characteristics: emb.medical_case.characteristics,
          risk_factors:    emb.medical_case.risk_factors
        }
      end
  end
end
