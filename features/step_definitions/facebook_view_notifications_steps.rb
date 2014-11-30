Then(/^The program views notifications$/) do
  
  facebook_login
  
  facebook_view_notifications
  
end

def facebook_view_notifications
  
  facebook_open_notifications_dropdown
  
  facebook_wait_for_notifications_dropdown_content
  
  wait dev: 1, pro: 3
  
  facebook_close_notifications_dropdown
  
end