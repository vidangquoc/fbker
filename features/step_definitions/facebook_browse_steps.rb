Then(/^The program logins with the account and browses facebook/) do
  
  facebook_login
    
  facebook_browse
  
end

def facebook_browse
  
  get_browse_schema.each do |action|
    
    if @session.running?
      
      if action == :facebook_handle_incomming_friend_requests
        with_element_not_found_handler{ facebook_handle_incomming_friend_requests }
      else
        send action
      end
      
    end
    
  end
  
end

def get_browse_schema
  
  if @account.can_post_story?
    [:facebook_post_stories,:facebook_handle_incomming_friend_requests]
  elsif @account.suitable_for_friend_invitation_activities?
    facebook_browse_schemas.sample
  else
    [[:facebook_update_number_of_friends,:facebook_view_notifications].sample, :facebook_handle_incomming_friend_requests].shuffle
  end
 
end

def facebook_browse_schemas
  #facebook_add_friends
  #facebook_handle_incomming_friend_requests
  #facebook_like_stories
  #facebook_update_number_of_friends
  #facebook_view_notifications
  #facebook_post_stories
  [    
    [
      :facebook_like_stories,
      :facebook_handle_incomming_friend_requests,
      :facebook_view_notifications,
      :facebook_add_friends,
      :facebook_update_number_of_friends,
    ],
    [
      :facebook_like_stories,
      :facebook_handle_incomming_friend_requests,
      :facebook_view_notifications,
      :facebook_update_number_of_friends,
      :facebook_add_friends,
    ],
    [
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
    ],
    [
      :facebook_like_stories,
      :facebook_update_number_of_friends,
      :facebook_add_friends,
      :facebook_handle_incomming_friend_requests,
      :facebook_view_notifications,
    ],
    [
      :facebook_like_stories,
      :facebook_update_number_of_friends,
      :facebook_handle_incomming_friend_requests,
      :facebook_view_notifications,
      :facebook_add_friends,
    ]
  ]
  
end
