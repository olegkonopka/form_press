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

ActiveRecord::Schema[8.0].define(version: 2025_10_01_121127) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "entries", force: :cascade do |t|
    t.bigint "submission_id", null: false
    t.bigint "form_component_id", null: false
    t.bigint "field_id", null: false
    t.text "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["field_id", "form_component_id", "submission_id", "created_at", "value"], name: "index_entries_covering_value"
    t.index ["field_id"], name: "index_entries_on_field_id"
    t.index ["form_component_id"], name: "index_entries_on_form_component_id"
    t.index ["submission_id"], name: "index_entries_on_submission_id"
  end

  create_table "fields", force: :cascade do |t|
    t.string "name", null: false
    t.integer "kind", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_fields_on_name"
  end

  create_table "form_components", force: :cascade do |t|
    t.bigint "form_id", null: false
    t.bigint "field_id", null: false
    t.integer "component_position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "component_name", default: "", null: false
    t.index ["field_id"], name: "index_form_components_on_field_id"
    t.index ["form_id", "component_position"], name: "index_form_components_on_form_id_and_position"
    t.index ["form_id"], name: "index_form_components_on_form_id"
  end

  create_table "forms", force: :cascade do |t|
    t.string "title", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "submissions", force: :cascade do |t|
    t.bigint "form_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["form_id"], name: "index_submissions_on_form_id"
  end

  add_foreign_key "entries", "fields"
  add_foreign_key "entries", "form_components"
  add_foreign_key "entries", "submissions"
  add_foreign_key "form_components", "fields"
  add_foreign_key "form_components", "forms"
  add_foreign_key "submissions", "forms"
end
