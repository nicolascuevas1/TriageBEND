class CreateMedicalCases < ActiveRecord::Migration[8.0]
  def change
    create_table :medical_cases do |t|
      t.string  :symptom_group,       null: false
      t.string  :diagnosis,           null: false
      t.decimal :urgency_score,       precision: 4, scale: 2, null: false
      t.text    :recommendation,      null: false
      t.string  :characteristics,     array: true, default: []
      t.string  :additional_symptoms, array: true, default: []
      t.string  :risk_factors,        array: true, default: []
      t.text    :embedding_text,      null: false
      t.timestamps
    end

    add_index :medical_cases, :symptom_group
    add_index :medical_cases, :urgency_score
  end
end
