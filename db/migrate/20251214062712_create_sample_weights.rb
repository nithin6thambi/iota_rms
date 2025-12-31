class CreateSampleWeights < ActiveRecord::Migration[8.1]
  def change
    create_table :sample_weights do |t|
      t.string :device_id
      t.string :sample_id
      t.string :employee_id
      t.decimal :weight_g
      t.jsonb :raw_payload

      t.timestamps
    end
  end
end
