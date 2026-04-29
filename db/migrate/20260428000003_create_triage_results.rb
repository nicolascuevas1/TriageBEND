class CreateTriageResults < ActiveRecord::Migration[8.0]
  def change
    create_table :triage_results do |t|
      t.uuid    :request_id,          null: false, default: -> { "gen_random_uuid()" }
      t.string  :symptom_locations,   array: true, default: []
      t.jsonb   :pain_characteristics, default: {}
      t.string  :additional_symptoms, array: true, default: []
      t.jsonb   :patient_info,        default: {}
      t.decimal :urgency_score,       precision: 4, scale: 2
      t.string  :category
      t.string  :result_level
      t.string  :action
      t.jsonb   :similar_cases,       default: []
      t.text    :llm_explanation
      t.text    :disclaimer
      t.timestamps
    end

    add_index :triage_results, :request_id, unique: true
    add_index :triage_results, :urgency_score
    add_index :triage_results, :category
  end
end
