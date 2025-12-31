class CreateBatches < ActiveRecord::Migration[8.1]
  def change
    create_table :batches do |t|
      t.string :batch_code, null: false

      t.references :recipe, null: false, foreign_key: true
      t.references :operator, null: false, foreign_key: { to_table: :users }

      t.string :status, null: false, default: "in_progress"
      # in_progress | completed | aborted

      t.datetime :started_at
      t.datetime :completed_at

      t.string :device_id

      t.timestamps
    end

    add_index :batches, :batch_code, unique: true
    add_index :batches, :status
  end
end
