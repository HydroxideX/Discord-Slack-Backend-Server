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

ActiveRecord::Schema[8.1].define(version: 2025_11_05_102127) do
  create_table "chats", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "clientapp_id", null: false
    t.datetime "created_at", null: false
    t.integer "messages_count"
    t.integer "number"
    t.datetime "updated_at", null: false
    t.index ["clientapp_id", "number"], name: "index_chats_on_clientapp_id_and_number", unique: true
    t.index ["clientapp_id"], name: "index_chats_on_clientapp_id"
  end

  create_table "clientapps", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.integer "chats_count"
    t.integer "clientapp_id"
    t.datetime "created_at", null: false
    t.string "name"
    t.string "token"
    t.datetime "updated_at", null: false
    t.index ["token"], name: "index_clientapps_on_token", unique: true
  end

  create_table "messages", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "body"
    t.bigint "chat_id", null: false
    t.text "content"
    t.datetime "created_at", null: false
    t.integer "number"
    t.datetime "updated_at", null: false
    t.index ["chat_id"], name: "index_messages_on_chat_id"
  end

  add_foreign_key "chats", "clientapps"
  add_foreign_key "messages", "chats"
end
