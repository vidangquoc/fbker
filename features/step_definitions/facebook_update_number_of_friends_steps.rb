Then(/^The program updates number of friends of the account$/) do
  
  facebook_login
  
  facebook_update_number_of_friends
  
end

def facebook_update_number_of_friends
  
  facebook_to_page :profile
  
  number_of_friends = find('#fbTimelineHeadline a[href*=friends] span:first-child').text.strip.gsub(/[,\.]/,'').to_i
  
  @account.update_attribute :number_of_friends, number_of_friends
  
  FriendChange.track(@account.id, number_of_friends)
  FriendMicroChange.track(@account.id, number_of_friends)
  
end