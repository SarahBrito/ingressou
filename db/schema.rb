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

ActiveRecord::Schema[8.0].define(version: 2025_06_19_123329) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "addresses", force: :cascade do |t|
    t.string "street", null: false
    t.string "number"
    t.string "complement"
    t.string "neighborhood"
    t.string "city", null: false
    t.string "state", null: false
    t.string "zip_code"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "categories", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "events", force: :cascade do |t|
    t.string "title", null: false
    t.text "description"
    t.datetime "starts_at", null: false
    t.datetime "ends_at", null: false
    t.bigint "address_id"
    t.bigint "producer_id"
    t.bigint "category_id"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "tickets_quantity", default: 0, null: false
    t.index ["address_id"], name: "index_events_on_address_id"
    t.index ["category_id"], name: "index_events_on_category_id"
    t.index ["producer_id"], name: "index_events_on_producer_id"
  end

  create_table "lots", force: :cascade do |t|
    t.bigint "event_id", null: false
    t.integer "price_cents", null: false
    t.datetime "starts_on", null: false
    t.datetime "ends_on", null: false
    t.string "status", default: "inactive"
    t.string "ancestry", collation: "C"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ancestry"], name: "index_lots_on_ancestry"
    t.index ["event_id"], name: "index_lots_on_event_id"
  end

  create_table "orders", force: :cascade do |t|
    t.bigint "event_id", null: false
    t.string "status", default: "pending"
    t.integer "amount_cents", null: false
    t.integer "quantity", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_orders_on_event_id"
  end

  create_table "producers", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "name", null: false
    t.text "description"
    t.string "website"
    t.string "social_media"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_producers_on_user_id"
  end

  create_table "tickets", force: :cascade do |t|
    t.bigint "lot_id", null: false
    t.bigint "order_id", null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lot_id"], name: "index_tickets_on_lot_id"
    t.index ["order_id"], name: "index_tickets_on_order_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "events", "addresses"
  add_foreign_key "events", "categories"
  add_foreign_key "events", "producers"
  add_foreign_key "lots", "events"
  add_foreign_key "orders", "events"
  add_foreign_key "producers", "users"
  add_foreign_key "tickets", "lots"
  add_foreign_key "tickets", "orders"
end
