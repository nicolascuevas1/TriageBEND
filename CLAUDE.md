# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Run all tests
bundle exec rspec

# Run a single spec file
bundle exec rspec spec/services/triage_service_spec.rb

# Run a single example by line number
bundle exec rspec spec/requests/api/v1/triages_spec.rb:30

# Database
rails db:migrate
rails db:migrate RAILS_ENV=test
rails db:seed   # requires embeddings service running on :5001

# Server (port 3001, not default 3000)
rails server -p 3001

# Start infrastructure (PostgreSQL on :5433, Redis on :6379)
docker compose up -d
```

## Architecture

**Request flow:** Flutter → `TriagesController#create` → `TriageService.perform` → [EmbeddingsService → VectorSearchService → OllamaService] → `TriageResult.create!` → `TriageResultSerializer`

**Services** (`app/services/`):
- `EmbeddingsService` — POSTs symptom text to Python SentenceTransformers on `localhost:5001/embed`, returns 768D float array. Raises `ServiceUnavailableError` (connection refused/timeout) or `ServiceError` (bad HTTP status); `ServiceUnavailableError` is rescued globally in `ApplicationController` → 503.
- `VectorSearchService` — uses `neighbor` gem's `.nearest_neighbors(:embedding, vector, distance: "cosine").limit(5)` on `MedicalCaseEmbedding`. Cosine similarity = `1 - neighbor_distance`.
- `OllamaService` — POSTs to `localhost:11434/api/generate` with `stream: false`. **All errors are silent fallback** — connection failures, timeouts, and JSON parse errors all return `FALLBACK_MSG` instead of raising.
- `TriageService` — orchestrator: embed → search → score → explain → persist. Scoring: `base_score` (from top-1 similar case's `urgency_score`) + `SYMPTOM_BOOSTS` + `pain_intensity_boost` + `age_multiplier` (×1.3 if >65) + `comorbidity_boost`, capped at 10.0.

**Models:**
- `MedicalCaseEmbedding` uses `has_neighbors :embedding` (neighbor gem macro). The IVFFLAT index on `embedding` is NOT in migrations — it's created in `db/seeds.rb` after data is populated, with `lists = count/10`.
- `TriageResult` has `before_validation(on: :create)` that sets `request_id = SecureRandom.uuid`. The GET `/triages/:id` endpoint looks up by `request_id` UUID, not the integer PK.

**Controllers:** `TriagesController` has `wrap_parameters false` — Flutter sends params at the top level (not nested under `triage:`). No `params.require` — missing params are handled gracefully by the service layer.

**Scoring constants** are in `TriageService`: `SYMPTOM_BOOSTS`, `COMORBIDITY_BOOSTS`, `CATEGORIES`. The `conditions` field in `patient_info` uses Spanish labels from Flutter's `kCommonConditions` (e.g., `"Hipertensión"`, `"Cardiopatía"`), mapped via downcased keys in `COMORBIDITY_BOOSTS`.

**Response shape** from `TriageResultSerializer` includes `result_level` (`emergency`/`urgency`/`medicalConsult`/`selfCare`) which maps directly to Flutter's `ResultLevel` enum, in addition to `category` (Spanish: `CRÍTICO`/`ALTO`/`MODERADO`/`BAJO`).

## External dependencies

| Service | Port | Used by | Failure behavior |
|---------|------|---------|-----------------|
| PostgreSQL (Docker) | 5433 | ActiveRecord | — |
| Redis (Docker) | 6379 | Sidekiq | — |
| SentenceTransformers (Python) | 5001 | `EmbeddingsService` | raises `ServiceUnavailableError` → 503 |
| Ollama/Mistral | 11434 | `OllamaService` | silent fallback message |

## Testing notes

External HTTP calls are stubbed with WebMock in all specs. Services are stubbed at the class level (`allow(EmbeddingsService).to receive(:embed)...`) in request specs. The test DB port is also 5433 (same Docker container, different database).
