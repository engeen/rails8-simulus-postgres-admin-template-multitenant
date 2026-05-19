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

ActiveRecord::Schema[8.1].define(version: 2026_05_19_000100) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "accounts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
  end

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

  create_table "api_requests", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "endpoint", null: false
    t.text "error_message"
    t.string "kind", null: false
    t.string "model", null: false
    t.jsonb "request_payload", default: {}, null: false
    t.jsonb "response_payload", default: {}, null: false
    t.text "response_text"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_api_requests_on_created_at"
    t.index ["kind"], name: "index_api_requests_on_kind"
  end

  create_table "article_prompts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "text", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_article_prompts_on_created_at"
  end

  create_table "articles", force: :cascade do |t|
    t.bigint "author_id"
    t.jsonb "categories", default: [], null: false
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.bigint "keyword_id", null: false
    t.integer "kind", default: 0, null: false
    t.text "seo_description", default: "", null: false
    t.jsonb "seo_keywords", default: [], null: false
    t.string "seo_title", default: "", null: false
    t.string "slug", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_articles_on_author_id"
    t.index ["keyword_id"], name: "index_articles_on_keyword_id"
    t.index ["kind"], name: "index_articles_on_kind"
    t.index ["slug"], name: "index_articles_on_slug", unique: true
  end

  create_table "authors", force: :cascade do |t|
    t.text "about"
    t.bigint "article_prompt_id"
    t.datetime "created_at", null: false
    t.integer "kind", default: 0, null: false
    t.string "name", null: false
    t.integer "status", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["article_prompt_id"], name: "index_authors_on_article_prompt_id"
    t.index ["kind"], name: "index_authors_on_kind"
    t.index ["status"], name: "index_authors_on_status"
  end

  create_table "automated_logs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "job_type", null: false
    t.text "log_output", default: "", null: false
    t.jsonb "result", default: {}, null: false
    t.datetime "run_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_automated_logs_on_created_at"
    t.index ["job_type"], name: "index_automated_logs_on_job_type"
    t.index ["run_at"], name: "index_automated_logs_on_run_at"
  end

  create_table "contact_requests", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.text "message", null: false
    t.string "subject", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_contact_requests_on_created_at"
    t.index ["email"], name: "index_contact_requests_on_email"
  end

  create_table "keywords", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "ended"
    t.string "geo", null: false
    t.jsonb "related_news", default: [], null: false
    t.datetime "started"
    t.string "terms", null: false
    t.integer "traffic", default: 0, null: false
    t.jsonb "trend_breakdown", default: [], null: false
    t.datetime "updated_at", null: false
    t.index ["created_at", "traffic"], name: "index_keywords_on_created_at_and_traffic"
    t.index ["geo", "terms"], name: "index_keywords_on_geo_and_terms", unique: true
    t.index ["geo"], name: "index_keywords_on_geo"
  end

  create_table "settings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "key", null: false
    t.datetime "updated_at", null: false
    t.jsonb "value", default: [], null: false
    t.index ["key"], name: "index_settings_on_key", unique: true
  end

  create_table "taggings", force: :cascade do |t|
    t.string "context", limit: 128
    t.datetime "created_at", precision: nil
    t.bigint "tag_id"
    t.bigint "taggable_id"
    t.string "taggable_type"
    t.bigint "tagger_id"
    t.string "tagger_type"
    t.string "tenant", limit: 128
    t.index ["context"], name: "index_taggings_on_context"
    t.index ["tag_id", "taggable_id", "taggable_type", "context", "tagger_id", "tagger_type"], name: "taggings_idx", unique: true
    t.index ["tag_id"], name: "index_taggings_on_tag_id"
    t.index ["taggable_id", "taggable_type", "context"], name: "taggings_taggable_context_idx"
    t.index ["taggable_id", "taggable_type", "tagger_id", "context"], name: "taggings_idy"
    t.index ["taggable_id"], name: "index_taggings_on_taggable_id"
    t.index ["taggable_type", "taggable_id"], name: "index_taggings_on_taggable_type_and_taggable_id"
    t.index ["taggable_type"], name: "index_taggings_on_taggable_type"
    t.index ["tagger_id", "tagger_type"], name: "index_taggings_on_tagger_id_and_tagger_type"
    t.index ["tagger_id"], name: "index_taggings_on_tagger_id"
    t.index ["tagger_type", "tagger_id"], name: "index_taggings_on_tagger_type_and_tagger_id"
    t.index ["tenant"], name: "index_taggings_on_tenant"
  end

  create_table "tags", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "taggings_count", default: 0
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_tags_on_name", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.datetime "confirmation_sent_at"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "role", default: 0, null: false
    t.string "unconfirmed_email"
    t.datetime "updated_at", null: false
    t.index ["confirmation_token"], name: "index_users_on_confirmation_token", unique: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "users_accounts", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.datetime "created_at", null: false
    t.integer "role", default: 1, null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["account_id"], name: "index_users_accounts_on_account_id"
    t.index ["user_id", "account_id"], name: "index_users_accounts_on_user_id_and_account_id", unique: true
    t.index ["user_id"], name: "index_users_accounts_on_user_id"
  end

  create_table "vast_instances", force: :cascade do |t|
    t.string "actual_status"
    t.datetime "created_at", null: false
    t.string "cur_state"
    t.decimal "dph_total", precision: 10, scale: 4
    t.string "geolocation"
    t.string "gpu_name"
    t.integer "gpu_ram_mb"
    t.string "intended_status"
    t.string "label"
    t.string "machine_id"
    t.integer "num_gpus"
    t.string "public_ipaddr"
    t.jsonb "raw_payload", default: {}, null: false
    t.decimal "reliability", precision: 6, scale: 4
    t.datetime "setup_checked_at"
    t.text "setup_error_message"
    t.boolean "setup_marker_present", default: false, null: false
    t.string "setup_status", default: "unknown", null: false
    t.string "ssh_host"
    t.integer "ssh_port"
    t.datetime "updated_at", null: false
    t.string "vast_id", null: false
    t.index ["actual_status"], name: "index_vast_instances_on_actual_status"
    t.index ["dph_total"], name: "index_vast_instances_on_dph_total"
    t.index ["setup_status"], name: "index_vast_instances_on_setup_status"
    t.index ["vast_id"], name: "index_vast_instances_on_vast_id", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "articles", "authors", on_delete: :nullify
  add_foreign_key "articles", "keywords"
  add_foreign_key "authors", "article_prompts"
  add_foreign_key "taggings", "tags"
  add_foreign_key "users_accounts", "accounts"
  add_foreign_key "users_accounts", "users"
end
