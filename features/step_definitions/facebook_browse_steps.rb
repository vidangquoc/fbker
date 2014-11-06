Then(/^The program logins with the account and browses facebook/) do
  
  facebook_login
    
  facebook_do_browse_action(facebook_browse_schemas.sample)
  
end

def facebook_do_browse_action(actions)
  
  actions.each do |action|
    
    if @session.running?
      
      if action == :facebook_handle_incomming_friend_requests
        with_element_not_found_handler{ facebook_handle_incomming_friend_requests }
      else
        send action
      end
      
    end
    
  end
  
end

def facebook_browse_schemas
  #facebook_add_friends
  #facebook_clean_outgoing_friend_requests
  #facebook_handle_incomming_friend_requests
  #facebook_like_stories
  #facebook_update_number_of_friends
  #facebook_view_notifications
  [
    [
      :facebook_like_stories,
      :facebook_handle_incomming_friend_requests,
      :facebook_view_notifications,
      :facebook_post_stories,
      :facebook_add_friends,
      :facebook_update_number_of_friends,
    ],
    [
      :facebook_like_stories,
      :facebook_post_stories,
      :facebook_handle_incomming_friend_requests,
      :facebook_view_notifications,
      :facebook_update_number_of_friends,
      :facebook_add_friends,
    ],
    [
      :facebook_post_stories,
      :facebook_like_stories,
      :facebook_add_friends,
      :facebook_update_number_of_friends,
      :facebook_handle_incomming_friend_requests,
      :facebook_view_notifications,
    ],
    [
      :facebook_like_stories,
      :facebook_add_friends,
      :facebook_handle_incomming_friend_requests,
      :facebook_view_notifications,
      :facebook_update_number_of_friends,
      :facebook_post_stories,
    ],
    [
      :facebook_like_stories,
      :facebook_update_number_of_friends,
      :facebook_add_friends,
      :facebook_handle_incomming_friend_requests,
      :facebook_post_stories,
      :facebook_view_notifications,
    ],
    [
      :facebook_post_stories,
      :facebook_like_stories,
      :facebook_update_number_of_friends,
      :facebook_handle_incomming_friend_requests,
      :facebook_view_notifications,
      :facebook_add_friends,
    ]
  ]
  
end
