# encoding: UTF-8
# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 20150507083207) do

  create_table "account_configurations", force: true do |t|
    t.integer "account_id"
    t.integer "friend_requests_quota_per_day"
    t.integer "friend_requests_max_pending"
    t.integer "friend_requests_max_hours"
    t.integer "friend_requests_min_auto_clean_minutes"
    t.integer "friend_requests_number_per_session"
  end

  create_table "accounts", force: true do |t|
    t.string   "first_name"
    t.string   "last_name"
    t.string   "email_password"
    t.string   "country"
    t.integer  "zipcode"
    t.date     "birthday"
    t.string   "gender"
    t.string   "alternate_email"
    t.boolean  "email_exist",                          default: false
    t.boolean  "facebook_account_exist",               default: false
    t.string   "facebook_password"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.boolean  "reach_max_pending_fb_friend_requests", default: false
    t.boolean  "facebook_ready_for_polling",           default: false
    t.integer  "number_of_friends",                    default: 0
    t.integer  "ok_requests",                          default: 0
    t.integer  "pending_requests",                     default: 0
    t.integer  "friend_invitation_warnings",           default: 0
    t.integer  "friend_suggestion_dialogs",            default: 0
    t.string   "email"
    t.string   "facebook_profile_name"
    t.datetime "facebook_friend_requests_cleaned_at"
    t.integer  "requests_older_than_48_hours",         default: 0
    t.string   "phone"
    t.integer  "requests_older_than_6_hours",          default: 0
    t.integer  "requests_older_than_12_hours",         default: 0
    t.integer  "requests_older_than_24_hours",         default: 0
    t.integer  "requests_total",                       default: 0
    t.integer  "friends_per_100_requests",             default: 0
    t.datetime "facebook_registered_at"
    t.text     "facebook_cookies"
    t.boolean  "new_to_facebook",                      default: false
    t.datetime "last_posted_story_at"
    t.boolean  "ready_for_friend_request",             default: false
    t.integer  "new_friend_invitation_warnings",       default: 0
    t.datetime "friend_request_readiness_disabled_at"
    t.string   "email2"
    t.string   "email2_password"
    t.boolean  "email2_exist"
    t.boolean  "friend_requests_restricted"
  end

  create_table "archive_accounts", force: true do |t|
    t.string   "email"
    t.text     "data"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "facebook_friend_requests", force: true do |t|
    t.integer  "account_id"
    t.string   "facebook_account_id"
    t.integer  "status",                   limit: 1, default: 0
    t.integer  "request_type",             limit: 1
    t.datetime "created_at"
    t.string   "name"
    t.integer  "number_of_mutual_friends", limit: 2
    t.string   "works_at"
  end

  add_index "facebook_friend_requests", ["facebook_account_id"], name: "index_facebook_friend_requests_on_facebook_account_id", using: :btree

  create_table "facebook_pages", force: true do |t|
    t.string   "facebook_id"
    t.string   "page_name"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.string   "url"
  end

  create_table "friend_changes", force: true do |t|
    t.integer "account_id"
    t.date    "date"
    t.integer "number_of_friends"
    t.integer "difference"
    t.integer "requests_sent",            default: 0
    t.integer "warnings",                 default: 0
    t.integer "warning_difference",       default: 0
    t.integer "friends_per_100_requests", default: 0
    t.integer "requests_received",        default: 0
  end

  add_index "friend_changes", ["account_id", "date"], name: "index_friend_changes_on_account_id_and_date", using: :btree

  create_table "friend_micro_changes", force: true do |t|
    t.integer  "account_id"
    t.integer  "number_of_friends", default: 0
    t.integer  "difference"
    t.integer  "requests_sent"
    t.date     "date"
    t.datetime "created_at"
  end

  create_table "friend_request_quota", force: true do |t|
    t.integer "account_id"
    t.integer "number_of_requests",      default: 0
    t.date    "date"
    t.integer "number_of_requests_left", default: 0
  end

  create_table "friend_total_changes", force: true do |t|
    t.date     "date"
    t.integer  "number_of_friends"
    t.integer  "difference"
    t.integer  "requests_sent"
    t.datetime "updated_at"
    t.integer  "warnings",                 default: 0
    t.integer  "warning_difference",       default: 0
    t.integer  "friends_per_100_requests", default: 0
    t.integer  "requests_received",        default: 0
  end

  create_table "invitation_batches", force: true do |t|
    t.integer  "account_id"
    t.integer  "invited_people"
    t.datetime "created_at"
    t.date     "created_date"
  end

  add_index "invitation_batches", ["account_id", "created_date"], name: "index_invitation_batches_on_account_id_and_created_date", using: :btree

  create_table "posts", force: true do |t|
    t.integer  "account_id"
    t.integer  "story_id"
    t.datetime "created_at"
  end

  create_table "stories", force: true do |t|
    t.string   "title"
    t.string   "story_type"
    t.string   "purpose"
    t.string   "url"
    t.integer  "expected_posted_times", default: 0
    t.integer  "posted_times",          default: 0
    t.integer  "priority",              default: 0
    t.boolean  "active",                default: false
    t.datetime "created_at"
    t.string   "image"
    t.string   "title_color"
    t.string   "title_position"
    t.string   "ad_title"
    t.string   "ad_title_position"
    t.string   "ad_title_color"
    t.integer  "target_page_id"
    t.string   "id_string"
  end

  create_table "system_configurations", force: true do |t|
    t.string "key"
    t.string "value"
  end

  add_index "system_configurations", ["key"], name: "index_system_configurations_on_key", unique: true, using: :btree

  create_table "system_messages", force: true do |t|
    t.string   "message_type"
    t.string   "message"
    t.datetime "created_at"
    t.integer  "account_id"
  end

  create_table "unhandled_error_messages", force: true do |t|
    t.string   "message"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "web_sessions", force: true do |t|
    t.integer  "account_id"
    t.string   "session_type"
    t.boolean  "stopped",                  default: false
    t.string   "status",                   default: "running"
    t.datetime "created_at"
    t.datetime "stopped_at"
    t.integer  "pid"
    t.string   "error_type"
    t.integer  "parent_session_id"
    t.integer  "lifetime_minutes"
    t.integer  "current_child_session_id"
    t.boolean  "error_handled"
    t.string   "error_message"
  end

end
