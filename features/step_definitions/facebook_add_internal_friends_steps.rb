Then(/^The program visits profile pages of five continuous accounts and invites$/) do
  
  facebook_login
  
  facebook_add_internal_friends
  
end

def facebook_add_internal_friends
  
  next_accounts = Account.where(['ID IN (?)', ( (@account.id + 1) .. (@account.id + 5) ).to_a ] )
  
  next_accounts.each do |account|
    
    visit "https://facebook.com/#{account.facebook_profile_name}"
    
    page.has_selector?('ul[role=navigation]')
    
    wait dev: 5, pro: 10
    
    if page.all('label.FriendRequestAdd').length > 0
            
      page.all('label.FriendRequestAdd').first.click
       
    end
    
  end
  
end