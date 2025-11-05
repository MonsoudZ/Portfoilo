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

ActiveRecord::Schema[8.1].define(version: 2025_11_05_204741) do
  create_table "client_websites", force: :cascade do |t|
    t.string "client_name"
    t.date "completed_at"
    t.datetime "created_at", null: false
    t.text "description"
    t.boolean "featured"
    t.string "image_url"
    t.string "live_url"
    t.string "project_name"
    t.text "technologies"
    t.datetime "updated_at", null: false
  end

  create_table "projects", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.boolean "featured"
    t.string "github_url"
    t.string "image_url"
    t.string "live_url"
    t.text "technologies"
    t.string "title"
    t.datetime "updated_at", null: false
  end
end
