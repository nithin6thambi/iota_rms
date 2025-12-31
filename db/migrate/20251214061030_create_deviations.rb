class CreateDeviations < ActiveRecord::Migration[8.1]
  def change
    create_table :deviations do |t|
      t.references :batch_item, null: false, foreign_key: true

      t.text :reason, null: false
      t.references :approved_by, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
