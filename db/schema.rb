# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_28_000003) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "vector"

  create_table "medical_case_embeddings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.vector "embedding", limit: 768
    t.bigint "medical_case_id", null: false
    t.datetime "updated_at", null: false
    t.index ["medical_case_id"], name: "index_medical_case_embeddings_on_medical_case_id"
  end

  create_table "medical_cases", force: :cascade do |t|
    t.string "additional_symptoms", default: [], array: true
    t.string "characteristics", default: [], array: true
    t.datetime "created_at", null: false
    t.string "diagnosis", null: false
    t.text "embedding_text", null: false
    t.text "recommendation", null: false
    t.string "risk_factors", default: [], array: true
    t.string "symptom_group", null: false
    t.datetime "updated_at", null: false
    t.decimal "urgency_score", precision: 4, scale: 2, null: false
    t.index ["symptom_group"], name: "index_medical_cases_on_symptom_group"
    t.index ["urgency_score"], name: "index_medical_cases_on_urgency_score"
  end

  create_table "triage_results", force: :cascade do |t|
    t.string "action"
    t.string "additional_symptoms", default: [], array: true
    t.string "category"
    t.datetime "created_at", null: false
    t.text "disclaimer"
    t.text "llm_explanation"
    t.jsonb "pain_characteristics", default: {}
    t.jsonb "patient_info", default: {}
    t.uuid "request_id", default: -> { "gen_random_uuid()" }, null: false
    t.string "result_level"
    t.jsonb "similar_cases", default: []
    t.string "symptom_locations", default: [], array: true
    t.datetime "updated_at", null: false
    t.decimal "urgency_score", precision: 4, scale: 2
    t.index ["category"], name: "index_triage_results_on_category"
    t.index ["request_id"], name: "index_triage_results_on_request_id", unique: true
    t.index ["urgency_score"], name: "index_triage_results_on_urgency_score"
  end

  add_foreign_key "medical_case_embeddings", "medical_cases"
end
