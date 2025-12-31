class CreateRecipes < ActiveRecord::Migration[8.1]
  def change
    create_table :recipes do |t|
      t.string  :name, null: false
      t.string  :product_type, null: false
      t.integer :version, null: false, default: 1

      t.string  :status, null: false, default: "draft"

      t.references :created_by, null: false, foreign_key: { to_table: :users }
      t.references :approved_by, foreign_key: { to_table: :users }
      t.datetime :approved_at

      t.timestamps
    end

    add_index :recipes, [:name, :version], unique: true
    add_index :recipes, :status
    add_index :recipes, :product_type
  end
end
