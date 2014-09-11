Then(/^The program visits facebook friend requests page and add friends$/) do
  
  login_facebook(@account)
    
  number_of_people_to_invite = @account.number_of_friend_requests_to_send_each_session
    
  if number_of_people_to_invite > 0
    
    to_facebook_friend_requests_page
    
    invited_people = 0
   
    invited_people = add_facebook_friends_on_friend_requests_page(number_of_people_to_invite)
        
    InvitationBatch.create(account_id: @account.id, invited_people: invited_people)
    
    @account.check_if_max_pending_fb_friend_requests_reached
      
  end
  
  logout_facebook
  
end

def add_facebook_friends_on_friend_requests_page(max_number_of_people_to_invite)
  
  invited_people = 0
  
  5.times do
    
    invited_people += invite_facebook_people(parse_facebook_people_list_on_facebook_friends_page, max_number_of_people_to_invite - invited_people)
    
    break if invited_people >= max_number_of_people_to_invite
    
    scroll_page_down
    
  end
  
  invited_people
  
end

def parse_facebook_people_list_on_facebook_friends_page
    
  people = []

  within '#fbSearchResultsBox' do
            
    people = parse_facebook_people_list(find('.friendBrowserCheckboxContentGrid')['innerHTML'])  
    
  end
  
  people
  
end

def parse_facebook_people_list(html, source = :friends_page)
    
  doc = Nokogiri::HTML.parse(html)
  
  people = []
  
  doc.css('ul li').each do |li|
    
    person = Person.new
    
    person.name                       = ( li.css('.friendBrowserNameTitle a').first.content rescue '' ).gsub(/(\s)+/,' ').strip    
    person.add_button_container_id    = ( li.css('.friendBrowserAddAsFriend').first['id'] rescue '' ).strip
    person.facebook_account_id        = person.add_button_container_id.scan(/\d+$/)[0]
    
    mutual_friends_css                = source == :friends_page ? '.friendBrowserMarginTopTiny' : '.friendBrowserContentAlignMiddle div.fsm.fwn.fcg'
    person.has_mutual_friends         = ( li.css(mutual_friends_css).first.content.strip rescue '' ) != ''    
    
    people << person if person.name != '' and person.add_button_container_id != ''
    
  end
  
  people.shuffle.sort.reverse
  
end

def invite_facebook_people(people_list, max_number_of_people_to_invite)
      
  invited_people = 0
  
  people_list.each do |person|
    
    if person.has_mutual_friends && ! FacebookFriendRequest.find_by(facebook_account_id: person.facebook_account_id)
      
      find("##{person.add_button_container_id} .FriendRequestAdd").click       
      FacebookFriendRequest.create(account_id: @account.id, facebook_account_id: person.facebook_account_id, request_type: 'outgoing')
     
      invited_people += 1
      
      sleep rand(20..30)/10.0
      
      confirm_facebook_friend_inviting_warning_if_shown

    end          
    
    break if invited_people >= max_number_of_people_to_invite
    
  end
  
  invited_people
    
end

def confirm_facebook_friend_inviting_warning_if_shown
  #TODO: add logic  
end

Person = Struct.new(:name, :add_button_container_id, :has_mutual_friends, :facebook_account_id) do
  
  def <=>(other)
    ( self.has_mutual_friends ? 1 : 0 ) <=> ( other.has_mutual_friends ? 1 : 0 )
  end  
  
end  