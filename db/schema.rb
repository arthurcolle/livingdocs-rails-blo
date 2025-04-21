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

ActiveRecord::Schema[8.0].define(version: 2025_04_20_024534) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_admin_comments", force: :cascade do |t|
    t.string "namespace"
    t.text "body"
    t.string "resource_type"
    t.integer "resource_id"
    t.string "author_type"
    t.integer "author_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_type", "author_id"], name: "index_active_admin_comments_on_author"
    t.index ["namespace"], name: "index_active_admin_comments_on_namespace"
    t.index ["resource_type", "resource_id"], name: "index_active_admin_comments_on_resource"
  end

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

  create_table "activity_logs", force: :cascade do |t|
    t.string "action"
    t.string "actor_type"
    t.integer "actor_id"
    t.string "target_type"
    t.integer "target_id"
    t.jsonb "metadata"
    t.integer "organization_id", null: false
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_activity_logs_on_organization_id"
    t.index ["user_id"], name: "index_activity_logs_on_user_id"
  end

  create_table "admin_users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "api_token"
    t.index ["api_token"], name: "index_admin_users_on_api_token", unique: true
    t.index ["email"], name: "index_admin_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_admin_users_on_reset_password_token", unique: true
  end

  create_table "agent_tasks", force: :cascade do |t|
    t.integer "agent_id", null: false
    t.string "name", null: false
    t.jsonb "input", default: {}
    t.jsonb "output", default: {}
    t.string "status", default: "pending"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_id", "created_at"], name: "index_agent_tasks_on_agent_id_and_created_at"
    t.index ["agent_id"], name: "index_agent_tasks_on_agent_id"
  end

  create_table "agents", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.string "status", default: "idle"
    t.jsonb "configuration", default: {}
    t.jsonb "capabilities", default: {}
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "system_prompt"
    t.index ["user_id", "name"], name: "index_agents_on_user_id_and_name", unique: true
    t.index ["user_id"], name: "index_agents_on_user_id"
  end

  create_table "announcements", force: :cascade do |t|
    t.string "title"
    t.text "body"
    t.datetime "starts_at"
    t.datetime "ends_at"
    t.string "target_audience"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "api_keys", force: :cascade do |t|
    t.integer "organization_id"
    t.integer "user_id"
    t.string "name"
    t.string "key"
    t.text "scopes"
    t.datetime "last_used_at"
    t.datetime "expires_at"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_api_keys_on_organization_id"
    t.index ["user_id"], name: "index_api_keys_on_user_id"
  end

  create_table "api_usages", force: :cascade do |t|
    t.integer "user_id"
    t.integer "organization_id"
    t.integer "agent_id"
    t.integer "agent_task_id"
    t.string "model"
    t.integer "tokens_input"
    t.integer "tokens_output"
    t.decimal "cost"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_id"], name: "index_api_usages_on_agent_id"
    t.index ["agent_task_id"], name: "index_api_usages_on_agent_task_id"
    t.index ["organization_id"], name: "index_api_usages_on_organization_id"
    t.index ["user_id"], name: "index_api_usages_on_user_id"
  end

  create_table "article_taggings", force: :cascade do |t|
    t.integer "article_id", null: false
    t.integer "tag_id", null: false
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["article_id"], name: "index_article_taggings_on_article_id"
    t.index ["tag_id"], name: "index_article_taggings_on_tag_id"
    t.index ["user_id"], name: "index_article_taggings_on_user_id"
  end

  create_table "articles", force: :cascade do |t|
    t.string "title"
    t.string "slug"
    t.text "content"
    t.text "summary"
    t.integer "knowledge_base_id", null: false
    t.integer "user_id", null: false
    t.datetime "published_at"
    t.string "status"
    t.integer "view_count"
    t.integer "upvotes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["knowledge_base_id"], name: "index_articles_on_knowledge_base_id"
    t.index ["user_id"], name: "index_articles_on_user_id"
  end

  create_table "audit_logs", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "action"
    t.string "auditable_type"
    t.integer "auditable_id"
    t.text "details"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_audit_logs_on_user_id"
  end

  create_table "code_changes", force: :cascade do |t|
    t.string "path"
    t.text "previous_content"
    t.text "new_content"
    t.integer "admin_user_id", null: false
    t.string "change_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["admin_user_id"], name: "index_code_changes_on_admin_user_id"
  end

  create_table "comments", force: :cascade do |t|
    t.text "content"
    t.integer "article_id", null: false
    t.integer "user_id", null: false
    t.integer "parent_comment_id"
    t.string "status", default: "active"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["article_id"], name: "index_comments_on_article_id"
    t.index ["parent_comment_id"], name: "index_comments_on_parent_comment_id"
    t.index ["user_id"], name: "index_comments_on_user_id"
  end

  create_table "feature_flags", force: :cascade do |t|
    t.string "name"
    t.boolean "enabled"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "file_uploads", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.string "file_type"
    t.jsonb "metadata"
    t.bigint "user_id", null: false
    t.datetime "uploaded_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_file_uploads_on_user_id"
  end

  create_table "integration_settings", force: :cascade do |t|
    t.bigint "integration_id", null: false
    t.string "key"
    t.string "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["integration_id"], name: "index_integration_settings_on_integration_id"
  end

  create_table "integrations", force: :cascade do |t|
    t.string "name"
    t.string "provider"
    t.boolean "active"
    t.text "settings"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "knowledge_bases", force: :cascade do |t|
    t.string "name"
    t.string "slug"
    t.text "description"
    t.integer "organization_id", null: false
    t.integer "team_id", null: false
    t.string "visibility"
    t.string "category"
    t.string "tags"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_knowledge_bases_on_organization_id"
    t.index ["team_id"], name: "index_knowledge_bases_on_team_id"
  end

  create_table "ledger_accounts", force: :cascade do |t|
    t.string "name"
    t.string "account_type"
    t.integer "user_id"
    t.integer "organization_id"
    t.decimal "balance"
    t.string "status"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_ledger_accounts_on_organization_id"
    t.index ["user_id"], name: "index_ledger_accounts_on_user_id"
  end

  create_table "ledger_credits", force: :cascade do |t|
    t.decimal "amount"
    t.integer "ledger_account_id", null: false
    t.integer "ledger_entry_id", null: false
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ledger_account_id"], name: "index_ledger_credits_on_ledger_account_id"
    t.index ["ledger_entry_id"], name: "index_ledger_credits_on_ledger_entry_id"
  end

  create_table "ledger_debits", force: :cascade do |t|
    t.decimal "amount"
    t.integer "ledger_account_id", null: false
    t.integer "ledger_entry_id", null: false
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ledger_account_id"], name: "index_ledger_debits_on_ledger_account_id"
    t.index ["ledger_entry_id"], name: "index_ledger_debits_on_ledger_entry_id"
  end

  create_table "ledger_entries", force: :cascade do |t|
    t.string "entry_type"
    t.decimal "amount"
    t.datetime "entry_date"
    t.integer "ledger_account_id", null: false
    t.string "description"
    t.string "reference_type"
    t.integer "reference_id"
    t.boolean "processed"
    t.string "status"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ledger_account_id"], name: "index_ledger_entries_on_ledger_account_id"
  end

  create_table "llm_models", force: :cascade do |t|
    t.string "name"
    t.string "slug"
    t.integer "organization_id", null: false
    t.string "model_type"
    t.integer "context_window"
    t.integer "max_tokens_input"
    t.integer "max_tokens_output"
    t.decimal "input_price_per_token"
    t.decimal "output_price_per_token"
    t.jsonb "capabilities"
    t.jsonb "settings"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_llm_models_on_organization_id"
  end

  create_table "navbar_groups", force: :cascade do |t|
    t.string "name"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "navbar_items", force: :cascade do |t|
    t.string "name"
    t.string "url"
    t.integer "position"
    t.string "icon"
    t.boolean "visible"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "navbar_permissions", force: :cascade do |t|
    t.bigint "navbar_item_id", null: false
    t.string "role"
    t.boolean "allowed"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["navbar_item_id"], name: "index_navbar_permissions_on_navbar_item_id"
  end

  create_table "notification_deliveries", force: :cascade do |t|
    t.bigint "notification_id", null: false
    t.string "channel"
    t.datetime "delivered_at"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["notification_id"], name: "index_notification_deliveries_on_notification_id"
  end

  create_table "notification_preferences", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "notification_type"
    t.boolean "enabled"
    t.string "channel"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_notification_preferences_on_user_id"
  end

  create_table "notifications", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.text "message"
    t.datetime "read_at"
    t.string "notification_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_notifications_on_user_id"
  end

  create_table "organizations", force: :cascade do |t|
    t.string "name"
    t.string "slug"
    t.text "description"
    t.string "logo"
    t.jsonb "settings"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "provider_type"
    t.string "api_base_url"
    t.string "api_version"
    t.jsonb "provider_settings"
  end

  create_table "posts", force: :cascade do |t|
    t.string "title"
    t.text "body"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_posts_on_user_id"
  end

  create_table "projects", force: :cascade do |t|
    t.string "name"
    t.string "slug"
    t.text "description"
    t.integer "team_id", null: false
    t.integer "organization_id", null: false
    t.string "status"
    t.date "start_date"
    t.date "end_date"
    t.string "priority"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_projects_on_organization_id"
    t.index ["team_id"], name: "index_projects_on_team_id"
  end

  create_table "prompt_variables", force: :cascade do |t|
    t.integer "prompt_id", null: false
    t.string "name", null: false
    t.string "default_value"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["prompt_id", "name"], name: "index_prompt_variables_on_prompt_id_and_name", unique: true
    t.index ["prompt_id"], name: "index_prompt_variables_on_prompt_id"
  end

  create_table "prompts", force: :cascade do |t|
    t.string "title"
    t.text "body"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_prompts_on_user_id"
  end

  create_table "semantic_documents", force: :cascade do |t|
    t.string "document_type", null: false
    t.bigint "document_id", null: false
    t.jsonb "vector", default: [], null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["document_type", "document_id"], name: "index_semantic_documents_on_document_type_and_document_id", unique: true
    t.index ["vector"], name: "index_semantic_documents_on_vector", using: :gin
  end

  create_table "tags", force: :cascade do |t|
    t.string "name"
    t.string "slug"
    t.text "description"
    t.integer "organization_id", null: false
    t.integer "usage_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_tags_on_organization_id"
  end

  create_table "task_assignments", force: :cascade do |t|
    t.bigint "task_id", null: false
    t.bigint "user_id", null: false
    t.datetime "assigned_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["task_id"], name: "index_task_assignments_on_task_id"
    t.index ["user_id"], name: "index_task_assignments_on_user_id"
  end

  create_table "task_dependencies", force: :cascade do |t|
    t.bigint "task_id", null: false
    t.bigint "depends_on_task_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["depends_on_task_id"], name: "index_task_dependencies_on_depends_on_task_id"
    t.index ["task_id"], name: "index_task_dependencies_on_task_id"
  end

  create_table "task_recurrences", force: :cascade do |t|
    t.bigint "task_id", null: false
    t.string "rule"
    t.datetime "next_occurrence"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["task_id"], name: "index_task_recurrences_on_task_id"
  end

  create_table "task_templates", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.text "template"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tasks", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.datetime "due_at"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "teams", force: :cascade do |t|
    t.string "name"
    t.string "slug"
    t.text "description"
    t.integer "organization_id", null: false
    t.string "avatar"
    t.jsonb "settings"
    t.string "visibility"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_teams_on_organization_id"
  end

  create_table "timeline_events", force: :cascade do |t|
    t.string "title"
    t.text "description"
    t.string "event_type"
    t.string "object_type"
    t.integer "object_id"
    t.integer "user_id", null: false
    t.datetime "happened_at"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_timeline_events_on_user_id"
  end

  create_table "user_sessions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "session_token"
    t.string "device"
    t.datetime "last_seen_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_user_sessions_on_user_id"
  end

  create_table "user_settings", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "key"
    t.string "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_user_settings_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "username"
    t.string "email"
    t.string "stripe_token"
    t.string "google_token"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "google_uid"
    t.boolean "admin"
    t.string "api_token"
    t.integer "organization_id"
    t.index ["api_token"], name: "index_users_on_api_token", unique: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["organization_id"], name: "index_users_on_organization_id"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "webhook_events", force: :cascade do |t|
    t.bigint "webhook_id", null: false
    t.text "payload"
    t.datetime "delivered_at"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["webhook_id"], name: "index_webhook_events_on_webhook_id"
  end

  create_table "webhooks", force: :cascade do |t|
    t.string "url"
    t.string "event"
    t.boolean "active"
    t.string "secret"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "activity_logs", "organizations"
  add_foreign_key "activity_logs", "users"
  add_foreign_key "agent_tasks", "agents"
  add_foreign_key "agents", "users"
  add_foreign_key "api_keys", "organizations"
  add_foreign_key "api_keys", "users"
  add_foreign_key "api_usages", "agent_tasks"
  add_foreign_key "api_usages", "agents"
  add_foreign_key "api_usages", "organizations"
  add_foreign_key "api_usages", "users"
  add_foreign_key "article_taggings", "articles"
  add_foreign_key "article_taggings", "tags"
  add_foreign_key "article_taggings", "users"
  add_foreign_key "articles", "knowledge_bases"
  add_foreign_key "articles", "users"
  add_foreign_key "audit_logs", "users"
  add_foreign_key "code_changes", "admin_users"
  add_foreign_key "comments", "articles"
  add_foreign_key "comments", "comments", column: "parent_comment_id"
  add_foreign_key "comments", "users"
  add_foreign_key "file_uploads", "users"
  add_foreign_key "integration_settings", "integrations"
  add_foreign_key "knowledge_bases", "organizations"
  add_foreign_key "knowledge_bases", "teams"
  add_foreign_key "ledger_accounts", "organizations"
  add_foreign_key "ledger_accounts", "users"
  add_foreign_key "ledger_credits", "ledger_accounts"
  add_foreign_key "ledger_credits", "ledger_entries"
  add_foreign_key "ledger_debits", "ledger_accounts"
  add_foreign_key "ledger_debits", "ledger_entries"
  add_foreign_key "ledger_entries", "ledger_accounts"
  add_foreign_key "llm_models", "organizations"
  add_foreign_key "navbar_permissions", "navbar_items"
  add_foreign_key "notification_deliveries", "notifications"
  add_foreign_key "notification_preferences", "users"
  add_foreign_key "notifications", "users"
  add_foreign_key "posts", "users"
  add_foreign_key "projects", "organizations"
  add_foreign_key "projects", "teams"
  add_foreign_key "prompt_variables", "prompts"
  add_foreign_key "prompts", "users"
  add_foreign_key "tags", "organizations"
  add_foreign_key "task_assignments", "tasks"
  add_foreign_key "task_assignments", "users"
  add_foreign_key "task_dependencies", "tasks"
  add_foreign_key "task_dependencies", "tasks", column: "depends_on_task_id"
  add_foreign_key "task_recurrences", "tasks"
  add_foreign_key "teams", "organizations"
  add_foreign_key "timeline_events", "users"
  add_foreign_key "user_sessions", "users"
  add_foreign_key "user_settings", "users"
  add_foreign_key "users", "organizations"
  add_foreign_key "webhook_events", "webhooks"
end
