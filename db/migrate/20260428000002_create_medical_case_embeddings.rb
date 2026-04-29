class CreateMedicalCaseEmbeddings < ActiveRecord::Migration[8.0]
  def change
    enable_extension "vector"

    create_table :medical_case_embeddings do |t|
      t.references :medical_case, null: false, foreign_key: true, index: true
      t.column :embedding, :vector, limit: 768
      t.timestamps
    end
    # IVFFLAT index is created in db/seeds.rb after data is populated
    # to allow proper tuning of the lists parameter
  end
end
