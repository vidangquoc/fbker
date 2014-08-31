class CreateAccounts < ActiveRecord::Migration
  def change
    create_table :accounts do |t|
      t.string :first_name
      t.string :last_name
      t.string :email
      t.string :email_password
      t.string :country
      t.integer :zipcode # HCM city: 70999
      t.date :birthday
      t.string :gender
      t.string :country_code
      t.string :alternate_email
      t.boolean :email_exist, default: false
      t.boolean :facebook_account_exist, default: false
      t.string :facebook_password

      t.timestamps
    end
  end
end
