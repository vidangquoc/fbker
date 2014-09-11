#module Invitator
#  
#  #def invite_people_on_facebook_friends_page(max_number_of_people_to_invite)
#  #
#  #  invited_people = 0
#  #  
#  #  5.times do
#  #    
#  #    invited_people += invite_facebook_people(parse_facebook_people_list_on_facebook_friends_page, max_number_of_people_to_invite - invited_people)
#  #    
#  #    break if invited_people >= max_number_of_people_to_invite
#  #    
#  #    scroll_page_down
#  #    
#  #  end
#  #  
#  #  invited_people
#  #  
#  #end
#  
#  #def invite_people_on_facebook_welcome_page(max_number_of_people_to_invite)
#  #  
#  #  invited_people = 0
#  #  
#  #  5.times do
#  #    
#  #    invited_people += invite_facebook_people(parse_facebook_people_list_on_facebook_welcome_page, max_number_of_people_to_invite - invited_people)
#  #    
#  #    break if invited_people >= max_number_of_people_to_invite
#  #    
#  #    scroll_page_down
#  #    
#  #  end
#  #  
#  #  invited_people
#  #  
#  #end
#  
#  #def invite_facebook_people(people_list, max_number_of_people_to_invite)
#  #    
#  #  invited_people = 0
#  #  
#  #  people_list.each do |person|
#  #    
#  #    if person.has_mutual_friends && ! InvitedFacebookAccount.find_by(facebook_account_id: person.facebook_account_id)
#  #      
#  #      find("##{person.add_button_container_id} .FriendRequestAdd").click       
#  #      InvitedFacebookAccount.create(account_id: @account.id, facebook_account_id: person.facebook_account_id)
#  #     
#  #      invited_people += 1
#  #      
#  #      sleep rand(2..3)
#  #      
#  #      confirm_facebook_friend_inviting_warning_if_shown
#  #
#  #    end          
#  #    
#  #    break if invited_people >= max_number_of_people_to_invite
#  #    
#  #  end
#  #  
#  #  invited_people
#  #    
#  #end
#  
#  def confirm_facebook_friend_inviting_warning_if_shown
#    #TODO: add logic  
#  end
#  
#end
#
#World Invitator
