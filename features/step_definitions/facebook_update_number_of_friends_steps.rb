Then(/^The program updates number of friends of the account$/) do
  
  facebook_login(@account)
  
  facebook_update_number_of_friends
  
end

def facebook_update_number_of_friends
  
  to_facebook_profile
  
  @account.update_attribute :number_of_friends, find('#fbTimelineHeadline a[href*=friends] span:first-child').text.strip.to_i
  
end