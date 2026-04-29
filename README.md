# TriageBEND — Backend Rails para Prediagnóstico Médico

API REST en Rails 7/8 que analiza síntomas y retorna un puntaje de urgencia médica (0-10) usando embeddings vectoriales + LLM local.

## Stack

- **Rails 8.1** (API-only)
- **PostgreSQL 16 + pgvector** — búsqueda semántica con vectores 768D
- **Redis + Sidekiq** — jobs en background
- **SentenceTransformers** (Python local, puerto 5001) — generación de embeddings
- **Ollama + Mistral 7B** (local, puerto 11434) — explicaciones IA en español

## Setup rápido

### 1. Prerequisitos

```bash
# Ollama (en otra terminal, mantener corriendo)
ollama pull mistral
ollama serve   # puerto 11434

# Python SentenceTransformers (en otra terminal)
pip install sentence-transformers flask
# Levantar servidor de embeddings en puerto 5001
```

### 2. Servicios de base de datos

```bash
docker compose up -d   # PostgreSQL en :5433 y Redis en :6379
```

### 3. Variables de entorno

```bash
cp .env.example .env
# Ajustar credenciales si es necesario
```

### 4. Base de datos y datos iniciales

```bash
bundle install
rails db:create db:migrate
rails db:seed   # Requiere el servicio de embeddings corriendo
```

### 5. Servidor

```bash
rails server -p 3001
```

## API Endpoints

### POST /api/v1/triages

Analiza síntomas y retorna prediagnóstico con puntaje de urgencia.

**Request:**
```json
{
  "symptom_locations": ["chest", "leftArm"],
  "pain_characteristics": { "intensity": 9, "type": "opresivo", "duration": "20min" },
  "additional_symptoms": ["sudor_frio", "nauseas"],
  "patient_info": {
    "age": 55,
    "sex": "male",
    "conditions": ["Hipertensión", "Diabetes"]
  }
}
```

**Response (201):**
```json
{
  "request_id": "uuid-v4",
  "urgency_score": 9.2,
  "category": "CRÍTICO",
  "result_level": "emergency",
  "action": "LLAMAR AMBULANCIA",
  "similar_cases": [{ "diagnosis": "Infarto agudo de miocardio", "similarity": 0.95 }],
  "llm_explanation": "Los síntomas descritos...",
  "disclaimer": "Este resultado es orientativo...",
  "created_at": "2026-04-28T00:00:00Z"
}
```

**Categorías de urgencia:**

| Score | Category | result_level | Acción |
|-------|----------|-------------|--------|
| 8.5–10 | CRÍTICO | emergency | LLAMAR AMBULANCIA |
| 7.0–8.4 | ALTO | urgency | Consulta hoy |
| 4.0–6.9 | MODERADO | medicalConsult | Esta semana |
| 0–3.9 | BAJO | selfCare | Monitorea |

### GET /api/v1/triages/:request_id

Recupera resultado previo por UUID.

### GET /api/v1/symptom_options

Retorna las opciones válidas para el frontend Flutter:
- `locations` — valores de BodyZone
- `pain_types`, `additional_symptoms`
- `sex` — male/female/other
- `conditions` — comorbilidades en español

### GET /api/v1/health

Status de todos los servicios (DB, Redis, Embeddings, Ollama).

## Algoritmo de scoring

```
score = urgency_del_caso_más_similar
score += symptom_boosts (dolor_pecho: +3.0, dificultad_respirar: +2.5, etc.)
score += pain_intensity_boost (≥8: +0.5, ≥5: +0.2)
score *= age_multiplier (>65 años: ×1.3)
score += comorbidity_boost (Hipertensión: +0.4, Cardiopatía: +0.5, etc.)
score = min(score, 10.0)
```

## Dataset médico

100+ casos distribuidos en:
- Cardiología (20): Infarto 9.5, Disección aórtica 9.8, etc.
- Neurología (15): ACV/Stroke 9.8, Meningitis 9.5, etc.
- Respiratorio (15): Anafilaxia 10.0, Neumotórax 8.8, etc.
- GI/Abdominal (15): Peritonitis 9.5, Apendicitis 8.5, etc.
- Trauma (10), Pediatría (10), Salud Mental (10), Endocrino (5), ORL (5), Piel (5), Urología (5)

## Tests

```bash
bundle exec rspec --format documentation
```

24 specs cubriendo: EmbeddingsService, OllamaService, TriageService (scoring, multiplicadores, caps), y endpoints HTTP.

## Estructura

```
app/
  controllers/api/v1/
    triages_controller.rb
    symptom_options_controller.rb
    health_controller.rb
  models/
    medical_case.rb
    medical_case_embedding.rb
    triage_result.rb
  services/
    embeddings_service.rb    # texto → vector 768D
    vector_search_service.rb # top-5 casos similares
    ollama_service.rb        # explicación IA (con fallback)
    triage_service.rb        # orquestador + scoring
  serializers/
    triage_result_serializer.rb
```

## Integración con Flutter (TriageFEND)

El frontend Flutter usa `BodyZone` enum para `symptom_locations` y `UserProfile` para `patient_info`. El campo `result_level` en la respuesta mapea directamente a `ResultLevel` en Flutter:

```dart
enum ResultLevel { selfCare, medicalConsult, urgency, emergency }
```
