# Read about factories at https://github.com/thoughtbot/factory_girl

FactoryGirl.define do
  factory :account do
    first_name "MyString"
    last_name "MyString"
    email "MyString"
    email_password "MyString"
    country "MyString"
    zipcode 1
    birthday "2014-08-31"
    gender "MyString"
    country_code "MyString"
    alternate_email "MyString"
    email_exist false
    facebook_account_exist false
    facebook_password "MyString"
  end
end
