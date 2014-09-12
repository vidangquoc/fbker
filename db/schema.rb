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

ActiveRecord::Schema.define(version: 20140912145106) do

  create_table "accounts", force: true do |t|
    t.string   "first_name"
    t.string   "last_name"
    t.string   "email_base_name"
    t.string   "email_domain"
    t.string   "email_password"
    t.string   "country"
    t.integer  "zipcode"
    t.date     "birthday"
    t.string   "gender"
    t.string   "country_code"
    t.string   "alternate_email"
    t.boolean  "email_exist",                          default: false
    t.boolean  "facebook_account_exist",               default: false
    t.string   "facebook_password"
    t.datetime "created_at"
    t.datetime "updated_at"
    t.boolean  "reach_max_pending_fb_friend_requests", default: false
  end

  create_table "facebook_friend_requests", force: true do |t|
    t.integer  "account_id"
    t.string   "facebook_account_id"
    t.string   "status",              default: "pending"
    t.string   "request_type"
    t.datetime "created_at"
  end

  add_index "facebook_friend_requests", ["facebook_account_id"], name: "index_facebook_friend_requests_on_facebook_account_id", using: :btree

  create_table "invitation_batches", force: true do |t|
    t.integer  "account_id"
    t.integer  "invited_people"
    t.datetime "created_at"
  end

  create_table "invited_facebook_accounts", force: true do |t|
    t.string   "facebook_account_id"
    t.integer  "account_id"
    t.datetime "created_at"
    t.string   "status",              default: "pending"
  end

  add_index "invited_facebook_accounts", ["facebook_account_id"], name: "index_invited_facebook_accounts_on_facebook_account_id", using: :btree

  create_table "system_messages", force: true do |t|
    t.string   "message_type"
    t.binary   "message",      limit: 16777215
    t.datetime "created_at"
  end

  create_table "web_sessions", force: true do |t|
    t.integer  "account_id"
    t.string   "session_type"
    t.boolean  "stopped",                       default: false
    t.string   "status",                        default: "running"
    t.datetime "created_at"
    t.datetime "stopped_at"
    t.integer  "pid"
    t.string   "error_type"
    t.string   "message"
    t.binary   "error_trace",  limit: 16777215
  end

end
