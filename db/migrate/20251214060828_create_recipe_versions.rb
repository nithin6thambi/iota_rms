class CreateRecipeVersions < ActiveRecord::Migration[8.1]
  def change
    create_table :recipe_versions do |t|
      t.references :recipe, null: false, foreign_key: true
      t.integer :version, null: false

      t.jsonb :diff_json, null: false, default: {}
      t.references :created_by, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :recipe_versions, [:recipe_id, :version], unique: true
  end
end
