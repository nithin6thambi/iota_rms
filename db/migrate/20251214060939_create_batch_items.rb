class CreateBatchItems < ActiveRecord::Migration[8.1]
  def change
    create_table :batch_items do |t|
      t.references :batch, null: false, foreign_key: true
      t.references :recipe_ingredient, null: false, foreign_key: true

      t.decimal :target_weight_g, precision: 10, scale: 3, null: false
      t.decimal :actual_weight_g, precision: 10, scale: 3

      t.decimal :tolerance_min_g, precision: 10, scale: 3, null: false
      t.decimal :tolerance_max_g, precision: 10, scale: 3, null: false

      t.string :status, null: false, default: "pending"
      # pending | ok | deviation

      t.datetime :recorded_at

      t.timestamps
    end

    add_index :batch_items, :status
  end
end
