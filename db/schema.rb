# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_12_30_225924) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "audit_logs", force: :cascade do |t|
    t.string "action", null: false
    t.datetime "created_at", null: false
    t.bigint "entity_id", null: false
    t.string "entity_type", null: false
    t.jsonb "metadata", default: {}, null: false
    t.bigint "performed_by_id", null: false
    t.datetime "updated_at", null: false
    t.index ["action"], name: "index_audit_logs_on_action"
    t.index ["entity_type", "entity_id"], name: "index_audit_logs_on_entity_type_and_entity_id"
    t.index ["performed_by_id"], name: "index_audit_logs_on_performed_by_id"
  end

  create_table "batch_items", force: :cascade do |t|
    t.decimal "actual_weight_g", precision: 10, scale: 3
    t.bigint "batch_id", null: false
    t.datetime "created_at", null: false
    t.bigint "recipe_ingredient_id", null: false
    t.datetime "recorded_at"
    t.string "status", default: "pending", null: false
    t.decimal "target_weight_g", precision: 10, scale: 3, null: false
    t.decimal "tolerance_max_g", precision: 10, scale: 3, null: false
    t.decimal "tolerance_min_g", precision: 10, scale: 3, null: false
    t.datetime "updated_at", null: false
    t.index ["batch_id"], name: "index_batch_items_on_batch_id"
    t.index ["recipe_ingredient_id"], name: "index_batch_items_on_recipe_ingredient_id"
    t.index ["status"], name: "index_batch_items_on_status"
  end

  create_table "batches", force: :cascade do |t|
    t.string "batch_code", null: false
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.string "device_id"
    t.bigint "operator_id", null: false
    t.bigint "recipe_id", null: false
    t.datetime "started_at"
    t.string "status", default: "in_progress", null: false
    t.datetime "updated_at", null: false
    t.index ["batch_code"], name: "index_batches_on_batch_code", unique: true
    t.index ["operator_id"], name: "index_batches_on_operator_id"
    t.index ["recipe_id"], name: "index_batches_on_recipe_id"
    t.index ["status"], name: "index_batches_on_status"
  end

  create_table "deviations", force: :cascade do |t|
    t.bigint "approved_by_id"
    t.bigint "batch_item_id", null: false
    t.datetime "created_at", null: false
    t.text "reason", null: false
    t.datetime "updated_at", null: false
    t.index ["approved_by_id"], name: "index_deviations_on_approved_by_id"
    t.index ["batch_item_id"], name: "index_deviations_on_batch_item_id"
  end

  create_table "devices", force: :cascade do |t|
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.string "device_code", null: false
    t.string "device_type", null: false
    t.datetime "updated_at", null: false
    t.index ["device_code"], name: "index_devices_on_device_code", unique: true
  end

  create_table "recipe_ingredients", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.integer "position"
    t.bigint "recipe_id", null: false
    t.decimal "target_weight_g", precision: 10, scale: 3, null: false
    t.decimal "tolerance_max_g", precision: 10, scale: 3, null: false
    t.decimal "tolerance_min_g", precision: 10, scale: 3, null: false
    t.datetime "updated_at", null: false
    t.index ["recipe_id", "position"], name: "index_recipe_ingredients_on_recipe_id_and_position"
    t.index ["recipe_id"], name: "index_recipe_ingredients_on_recipe_id"
  end

  create_table "recipe_versions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.jsonb "diff_json", default: {}, null: false
    t.bigint "recipe_id", null: false
    t.datetime "updated_at", null: false
    t.integer "version", null: false
    t.index ["created_by_id"], name: "index_recipe_versions_on_created_by_id"
    t.index ["recipe_id", "version"], name: "index_recipe_versions_on_recipe_id_and_version", unique: true
    t.index ["recipe_id"], name: "index_recipe_versions_on_recipe_id"
  end

  create_table "recipes", force: :cascade do |t|
    t.datetime "approved_at"
    t.bigint "approved_by_id"
    t.datetime "created_at", null: false
    t.bigint "created_by_id", null: false
    t.string "name", null: false
    t.string "product_type", null: false
    t.string "status", default: "draft", null: false
    t.datetime "updated_at", null: false
    t.integer "version", default: 1, null: false
    t.index ["approved_by_id"], name: "index_recipes_on_approved_by_id"
    t.index ["created_by_id"], name: "index_recipes_on_created_by_id"
    t.index ["name", "version"], name: "index_recipes_on_name_and_version", unique: true
    t.index ["product_type"], name: "index_recipes_on_product_type"
    t.index ["status"], name: "index_recipes_on_status"
  end

  create_table "sample_weights", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "device_id"
    t.string "employee_id"
    t.jsonb "raw_payload"
    t.string "sample_id"
    t.datetime "updated_at", null: false
    t.decimal "weight_g"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "current_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "first_name"
    t.string "last_name"
    t.datetime "last_sign_in_at"
    t.string "last_sign_in_ip"
    t.string "phone_number"
    t.string "role", default: "operator", null: false
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "updated_at", null: false
    t.string "uuid", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["role"], name: "index_users_on_role"
    t.index ["uuid"], name: "index_users_on_uuid", unique: true
  end

  add_foreign_key "audit_logs", "users", column: "performed_by_id"
  add_foreign_key "batch_items", "batches"
  add_foreign_key "batch_items", "recipe_ingredients"
  add_foreign_key "batches", "recipes"
  add_foreign_key "batches", "users", column: "operator_id"
  add_foreign_key "deviations", "batch_items"
  add_foreign_key "deviations", "users", column: "approved_by_id"
  add_foreign_key "recipe_ingredients", "recipes"
  add_foreign_key "recipe_versions", "recipes"
  add_foreign_key "recipe_versions", "users", column: "created_by_id"
  add_foreign_key "recipes", "users", column: "approved_by_id"
  add_foreign_key "recipes", "users", column: "created_by_id"
end
