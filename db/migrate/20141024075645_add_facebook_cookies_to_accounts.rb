class AddFacebookCookiesToAccounts < ActiveRecord::Migration
  def change
    add_column :accounts, :facebook_cookies, :text
  end
end
