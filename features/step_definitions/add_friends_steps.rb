When(/^Id of an account, facebook account of which has been registered, is passed to the program$/) do
  @account = Account.find(ENV['ACCOUNT_ID'])
end

Then(/^The program login with the account and invites friends/) do

  #number_of_people_to_invite = ENV['NUMBER_OF_PEOPLE'] ? ENV['NUMBER_OF_PEOPLE'].to_i : number_of_people.to_i
  number_of_people_to_invite = rand(3..7)
  
  invited_people = 0

  login_facebook(@account)
    
  if facebook_welcome_page?
    
    invited_people = invite_people_on_facebook_welcome_page(number_of_people_to_invite)
    
  else
    
    from_facebook_home_to_friends_page
  
    invited_people = invite_people_on_facebook_friends_page(number_of_people_to_invite)
    
  end
  
  InvitationBatch.create(account_id: @account.id, invited_people: invited_people)
  
  logout_facebook
   
end

def facebook_welcome_page?
  current_url.include?('welcome')
end

def invite_people_on_facebook_friends_page(max_number_of_people_to_invite)
  
  invited_people = 0
  
  5.times do
    
    invited_people += invite_facebook_people(parse_facebook_people_list_on_facebook_friends_page, max_number_of_people_to_invite - invited_people)
    
    break if invited_people >= max_number_of_people_to_invite
    
    scroll_page_down
    
  end
  
  invited_people
  
end

def invite_people_on_facebook_welcome_page(max_number_of_people_to_invite)
  
  invited_people = 0
  
  5.times do
    
    invited_people += invite_facebook_people(parse_facebook_people_list_on_facebook_welcome_page, max_number_of_people_to_invite - invited_people)
    
    break if invited_people >= max_number_of_people_to_invite
    
    scroll_page_down
    
  end
  
  invited_people
  
end

def invite_facebook_people(people_list, max_number_of_people_to_invite)
    
  invited_people = 0
  
  people_list.each do |person|
    
    if person.has_mutual_friends && ! InvitedFacebookAccount.find_by(facebook_account_id: person.facebook_account_id)
      
      find("##{person.add_button_container_id} .FriendRequestAdd").click       
      InvitedFacebookAccount.create(account_id: @account.id, facebook_account_id: person.facebook_account_id)
     
      invited_people += 1
      
      sleep rand(2..3)
      
      confirm_facebook_friend_inviting_warning_if_shown

    end          
    
    break if invited_people >= max_number_of_people_to_invite
    
  end
  
  invited_people
    
end

def parse_facebook_people_list_on_facebook_welcome_page
  
  people = []

  within '#welcome_dashboard' do
            
    people = parse_facebook_people_list(find('.friendBrowserCheckboxContentGrid')['innerHTML'], :welcome)  
    
  end
  
  people
  
end

def parse_facebook_people_list_on_facebook_friends_page
  
  people = []

  within '#fbSearchResultsBox' do
            
    people = parse_facebook_people_list(find('.friendBrowserCheckboxContentGrid')['innerHTML'])  
    
  end
  
  people
  
end

def confirm_facebook_friend_inviting_warning_if_shown()
end


Person = Struct.new(:name, :add_button_container_id, :has_mutual_friends, :facebook_account_id) do
  
  def <=>(other)
    ( self.has_mutual_friends ? 1 : 0 ) <=> ( other.has_mutual_friends ? 1 : 0 )
  end  
  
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
