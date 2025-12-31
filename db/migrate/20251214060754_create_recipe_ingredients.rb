class CreateRecipeIngredients < ActiveRecord::Migration[8.1]
  def change
    create_table :recipe_ingredients do |t|
      t.references :recipe, null: false, foreign_key: true

      t.string  :name, null: false
      t.decimal :target_weight_g, precision: 10, scale: 3, null: false
      t.decimal :tolerance_min_g, precision: 10, scale: 3, null: false
      t.decimal :tolerance_max_g, precision: 10, scale: 3, null: false

      t.integer :position

      t.timestamps
    end

    add_index :recipe_ingredients, [:recipe_id, :position]
  end
end
