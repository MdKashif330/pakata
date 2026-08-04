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

ActiveRecord::Schema[8.1].define(version: 2026_08_04_192000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pg_trgm"
  enable_extension "unaccent"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "addresses", force: :cascade do |t|
    t.string "address"
    t.string "address_type"
    t.string "city"
    t.string "country"
    t.string "country_state"
    t.datetime "created_at", null: false
    t.integer "customer_id"
    t.string "mobile_number"
    t.integer "order_id"
    t.string "phone_number"
    t.datetime "updated_at", null: false
  end

  create_table "admin_categories", force: :cascade do |t|
    t.string "ancestry"
    t.datetime "created_at", null: false
    t.string "name"
    t.string "slug"
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["ancestry"], name: "index_admin_categories_on_ancestry"
  end

  create_table "admin_categories_products", id: false, force: :cascade do |t|
    t.integer "category_id"
    t.integer "product_id"
  end

  create_table "admin_category_translations", force: :cascade do |t|
    t.integer "admin_category_id", null: false
    t.datetime "created_at", null: false
    t.string "locale", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["admin_category_id"], name: "index_admin_category_translations_on_admin_category_id"
    t.index ["locale"], name: "index_admin_category_translations_on_locale"
  end

  create_table "admin_color_translations", force: :cascade do |t|
    t.integer "admin_color_id", null: false
    t.datetime "created_at", null: false
    t.string "locale", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.string "value"
    t.index ["admin_color_id"], name: "index_admin_color_translations_on_admin_color_id"
    t.index ["locale"], name: "index_admin_color_translations_on_locale"
  end

  create_table "admin_colors", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.string "value"
  end

  create_table "admin_colors_products", force: :cascade do |t|
    t.integer "color_id"
    t.datetime "created_at", null: false
    t.integer "product_id"
    t.datetime "updated_at", null: false
  end

  create_table "admin_deal_of_days", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expiry_time"
    t.integer "product_id"
    t.datetime "updated_at", null: false
  end

  create_table "admin_images", force: :cascade do |t|
    t.string "avatar_content_type"
    t.string "avatar_file_name"
    t.integer "avatar_file_size"
    t.integer "avatar_height"
    t.datetime "avatar_updated_at"
    t.integer "avatar_width"
    t.datetime "created_at", null: false
    t.integer "imageable_id"
    t.string "imageable_type"
    t.integer "product_id"
    t.datetime "updated_at", null: false
  end

  create_table "admin_product_translations", force: :cascade do |t|
    t.integer "admin_product_id", null: false
    t.datetime "created_at", null: false
    t.string "description"
    t.string "locale", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["admin_product_id"], name: "index_admin_product_translations_on_admin_product_id"
    t.index ["locale"], name: "index_admin_product_translations_on_locale"
  end

  create_table "admin_products", force: :cascade do |t|
    t.boolean "approved", default: false
    t.string "avatar_content_type"
    t.string "avatar_file_name"
    t.integer "avatar_file_size"
    t.datetime "avatar_updated_at"
    t.bigint "brand_id"
    t.string "condition", default: "New"
    t.datetime "created_at", null: false
    t.integer "delivery"
    t.string "description"
    t.integer "discounted_price"
    t.boolean "featured", default: false
    t.boolean "homepage", default: false
    t.string "identifier"
    t.text "key_points"
    t.string "name"
    t.string "pdf_content_type"
    t.string "pdf_file_name"
    t.integer "pdf_file_size"
    t.datetime "pdf_updated_at"
    t.string "pdf_url"
    t.integer "price"
    t.integer "quantity", default: 0
    t.string "slug"
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.string "video_url"
  end

  create_table "admin_products_sizes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "product_id"
    t.integer "size_id"
    t.datetime "updated_at", null: false
  end

  create_table "admin_promotions", force: :cascade do |t|
    t.string "code"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "admin_size_translations", force: :cascade do |t|
    t.integer "admin_size_id", null: false
    t.datetime "created_at", null: false
    t.string "locale", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.string "value"
    t.index ["admin_size_id"], name: "index_admin_size_translations_on_admin_size_id"
    t.index ["locale"], name: "index_admin_size_translations_on_locale"
  end

  create_table "admin_sizes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.string "value"
  end

  create_table "admin_testimonial_translations", force: :cascade do |t|
    t.integer "admin_testimonial_id"
    t.string "description"
    t.string "locale"
    t.string "name"
    t.string "value"
  end

  create_table "admin_testimonials", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "brands", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "cities", force: :cascade do |t|
    t.string "country"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "customers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "current_sign_in_at"
    t.inet "current_sign_in_ip"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "first_name"
    t.string "last_name"
    t.datetime "last_sign_in_at"
    t.inet "last_sign_in_ip"
    t.string "mobile_number"
    t.string "phone_number"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["email"], name: "index_customers_on_email", unique: true
    t.index ["reset_password_token"], name: "index_customers_on_reset_password_token", unique: true
  end

  create_table "friendly_id_slugs", force: :cascade do |t|
    t.datetime "created_at"
    t.string "scope"
    t.string "slug", null: false
    t.integer "sluggable_id", null: false
    t.string "sluggable_type", limit: 50
    t.index ["slug", "sluggable_type", "scope"], name: "index_friendly_id_slugs_uniqueness", unique: true
    t.index ["slug", "sluggable_type"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type"
    t.index ["sluggable_id"], name: "index_friendly_id_slugs_on_sluggable_id"
    t.index ["sluggable_type"], name: "index_friendly_id_slugs_on_sluggable_type"
  end

  create_table "line_items", force: :cascade do |t|
    t.integer "color_id"
    t.datetime "created_at", null: false
    t.integer "order_id"
    t.integer "product_id"
    t.integer "quantity"
    t.integer "size_id"
    t.datetime "updated_at", null: false
    t.integer "user_id"
  end

  create_table "newsletter_subscribers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.datetime "updated_at", null: false
  end

  create_table "orders", force: :cascade do |t|
    t.string "city"
    t.datetime "completed_at"
    t.string "country"
    t.string "country_state"
    t.datetime "created_at", null: false
    t.integer "customer_id"
    t.string "delivery_name"
    t.string "email"
    t.string "first_name"
    t.string "guest_token"
    t.string "last_name"
    t.string "number"
    t.string "order_notes"
    t.string "payment_state"
    t.decimal "payment_total", precision: 10, scale: 2, default: "0.0"
    t.string "payment_type"
    t.string "phone"
    t.string "shipment_state"
    t.text "special_instructions"
    t.string "state"
    t.decimal "total", precision: 10, scale: 2, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
  end

  create_table "payment_methods", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "pg_search_documents", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.integer "searchable_id"
    t.string "searchable_type"
    t.datetime "updated_at", null: false
    t.index ["searchable_type", "searchable_id"], name: "index_pg_search_documents_on_searchable_type_and_searchable_id"
  end

  create_table "pro_points", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "description"
    t.string "icon_class"
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "reserves", force: :cascade do |t|
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.integer "customer_id"
    t.integer "line_item_id"
    t.integer "order_id"
    t.integer "product_id"
    t.integer "quantity", default: 0
    t.datetime "updated_at", null: false
    t.integer "user_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.string "comment"
    t.integer "customer_id"
    t.integer "product_id"
    t.integer "rate"
  end

  create_table "roles", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "resource_id"
    t.string "resource_type"
    t.datetime "updated_at", null: false
    t.index ["name", "resource_type", "resource_id"], name: "index_roles_on_name_and_resource_type_and_resource_id"
    t.index ["name"], name: "index_roles_on_name"
  end

  create_table "searchkeywords", force: :cascade do |t|
    t.string "IPaddress"
    t.string "content"
    t.integer "count"
    t.datetime "created_at", null: false
    t.integer "customer_id"
    t.datetime "updated_at", null: false
  end

  create_table "stores", force: :cascade do |t|
    t.string "contact_address"
    t.string "contact_email"
    t.datetime "created_at", null: false
    t.string "currency", default: "USD", null: false
    t.integer "delivery_application"
    t.string "facebook_link"
    t.string "google_link"
    t.string "name"
    t.string "pintrest_link"
    t.string "twitter_link"
    t.datetime "updated_at", null: false
    t.string "youtube_link"
  end

  create_table "user_translations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "locale", null: false
    t.string "location"
    t.string "name"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["locale"], name: "index_user_translations_on_locale"
    t.index ["user_id"], name: "index_user_translations_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "avatar_content_type"
    t.string "avatar_file_name"
    t.integer "avatar_file_size"
    t.datetime "avatar_updated_at"
    t.datetime "created_at", null: false
    t.datetime "current_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "last_sign_in_at"
    t.string "last_sign_in_ip"
    t.float "lat"
    t.float "lng"
    t.string "location"
    t.string "name"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "sign_in_count", default: 0, null: false
    t.integer "store_id"
    t.datetime "updated_at", null: false
    t.boolean "verified", default: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "users_roles", id: false, force: :cascade do |t|
    t.integer "role_id"
    t.integer "user_id"
    t.index ["user_id", "role_id"], name: "index_users_roles_on_user_id_and_role_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
end
