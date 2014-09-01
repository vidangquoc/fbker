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

ActiveRecord::Schema.define(version: 20140901134751) do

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
    t.boolean  "email_exist",            default: false
    t.boolean  "facebook_account_exist", default: false
    t.string   "facebook_password"
    t.datetime "created_at"
    t.datetime "updated_at"
  end

  create_table "system_messages", force: true do |t|
    t.string   "message_type"
    t.string   "message"
    t.datetime "created_at"
  end

end
