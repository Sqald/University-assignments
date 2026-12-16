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

ActiveRecord::Schema[7.0].define(version: 2025_12_30_084426) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "admins", force: :cascade do |t|
    t.string "name", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "blocked_members", force: :cascade do |t|
    t.integer "member_id", null: false
    t.integer "blocked_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["blocked_id"], name: "index_blocked_members_on_blocked_id"
    t.index ["member_id"], name: "index_blocked_members_on_member_id"
  end

  create_table "bookmarks", force: :cascade do |t|
    t.integer "member_id", null: false
    t.integer "bookmarked_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["bookmarked_id"], name: "index_bookmarks_on_bookmarked_id"
    t.index ["member_id"], name: "index_bookmarks_on_member_id"
  end

  create_table "chats", force: :cascade do |t|
    t.text "content", null: false
    t.integer "member_id", null: false
    t.integer "reservation_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_chats_on_member_id"
    t.index ["reservation_id"], name: "index_chats_on_reservation_id"
  end

  create_table "contacts", force: :cascade do |t|
    t.integer "member_id", null: false
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_contacts_on_member_id"
  end

  create_table "free_dates", force: :cascade do |t|
    t.time "free_hour", null: false
    t.integer "weekday", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "free_dates_members", force: :cascade do |t|
    t.integer "free_date_id", null: false
    t.integer "member_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["free_date_id"], name: "index_free_dates_members_on_free_date_id"
    t.index ["member_id"], name: "index_free_dates_members_on_member_id"
  end

  create_table "members", force: :cascade do |t|
    t.string "name", null: false
    t.integer "sex", null: false
    t.string "email", null: false
    t.string "password_digest", null: false
    t.text "comment"
    t.date "birthday", null: false
    t.integer "price"
    t.boolean "special_member", default: false, null: false
    t.boolean "is_banned", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "regions", force: :cascade do |t|
    t.string "prefecture", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "regions_members", force: :cascade do |t|
    t.integer "member_id", null: false
    t.integer "region_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_regions_members_on_member_id"
    t.index ["region_id"], name: "index_regions_members_on_region_id"
  end

  create_table "reports", force: :cascade do |t|
    t.text "content", null: false
    t.integer "reservation_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["reservation_id"], name: "index_reports_on_reservation_id"
  end

  create_table "reservations", force: :cascade do |t|
    t.integer "status", default: 0, null: false
    t.datetime "meeting_at", null: false
    t.integer "hours", default: 1, null: false
    t.text "comment"
    t.integer "member_id"
    t.integer "rent_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_reservations_on_member_id"
    t.index ["rent_id"], name: "index_reservations_on_rent_id"
  end

  create_table "reserved_dates", force: :cascade do |t|
    t.integer "member_id", null: false
    t.integer "reservation_id", null: false
    t.datetime "date", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_reserved_dates_on_member_id"
    t.index ["reservation_id"], name: "index_reserved_dates_on_reservation_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.integer "reservation_id", null: false
    t.integer "member_id", null: false
    t.integer "stars", default: 3, null: false
    t.text "comment"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_reviews_on_member_id"
    t.index ["reservation_id"], name: "index_reviews_on_reservation_id"
  end

  create_table "tags", force: :cascade do |t|
    t.string "tag", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tags_members", force: :cascade do |t|
    t.integer "member_id", null: false
    t.integer "tag_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["member_id"], name: "index_tags_members_on_member_id"
    t.index ["tag_id"], name: "index_tags_members_on_tag_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "blocked_members", "members", column: "blocked_id"
  add_foreign_key "bookmarks", "members", column: "bookmarked_id"
end
