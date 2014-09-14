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
  
end

def add_facebook_friends_on_friend_requests_page(max_number_of_people_to_invite)
  
  invited_people = 0
  
  sleep(10)
  
  3.times do |i|
    
    30.times{ scroll_page_down(2) }

    invited_people += invite_facebook_people(parse_facebook_people_list_on_facebook_friends_page, max_number_of_people_to_invite - invited_people)
    
    break if invited_people >= max_number_of_people_to_invite
    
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
    person.facebook_account_id        = ( li.css('.friendBrowserAddAsFriend').first['id'] rescue '' ).strip.scan(/\d+$/)[0] || ''
    
    works_at_css                      = source == :friends_page ? '.friendBrowserMarginTopMini table tbody tr td:last-child' : '.friendBrowserMarginTopMini table tbody tr td:last-child span span'
    person.works_at                   = (li.css(works_at_css).first.content rescue '' ).strip.sub(/^(Làm việc tại)|(Works at)/,'').strip
    
    mutual_friends_css                = source == :friends_page ? '.friendBrowserMarginTopTiny' : '.friendBrowserContentAlignMiddle div.fsm.fwn.fcg'
    person.extract_number_of_mutual_friends( ( li.css(mutual_friends_css).first.content.strip rescue '' ) )
    
    people << person if person.name != '' and person.facebook_account_id != ''
    
  end
  
  people.sort.reverse
  
end

def invite_facebook_people(people_list, max_number_of_people_to_invite)
      
  invited_people = 0
  
  people_list.each do |person|
      
    if person.is_vietnamese? &&  person.has_mutual_friends && ! FacebookFriendRequest.find_by(facebook_account_id: person.facebook_account_id)
      
      scroll_to_and_click( find("#friendBrowserActionId_#{person.facebook_account_id} .FriendRequestAdd") )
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

Person = Struct.new(:name, :facebook_account_id, :number_of_mutual_friends, :works_at) do

  def <=>(other)
    self.number_of_mutual_friends <=> other.number_of_mutual_friends
  end

  def extract_number_of_mutual_friends(friends_string)

    self.number_of_mutual_friends = 0

    if friends_string =~ /\d+/
      self.number_of_mutual_friends = friends_string.scan(/\d+/)[0].to_i + 1
    elsif friends_string =~ /(and)|(và)/
      self.number_of_mutual_friends = 2
    end

  end

  def has_mutual_friends
    self.number_of_mutual_friends > 0
  end

  def is_vietnamese?

    Person::Language_detector ||= LanguageDetector.new

    Person::Language_detector.detect(self.name) == 'vi' || (self.works_at != '' && Person::Language_detector.detect(self.works_at) == 'vi' )

  end

end