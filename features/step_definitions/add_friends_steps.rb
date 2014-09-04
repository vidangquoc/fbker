When(/^Id of an account, facebook account of which has been registered, is passed to the program$/) do
  @account = Account.find(ENV['ACCOUNT_ID'])
end

Then(/^Then program can login with the count and add (\d+) friends$/) do |number_of_people|
  
  number_of_people_to_invite = ENV['NUMBER_OF_PEOPLE'] ? ENV['NUMBER_OF_PEOPLE'].to_i : number_of_people.to_i
  
  puts number_of_people_to_invite
  
  visit 'https://facebook.com'
  
  fillin 'email', @account.email
  fillin 'pass', @account.facebook_password
  click 'u_0_l'
  
  within('ul[role=navigation]') do
    page.all('a._1ayn')[1].click
  end
     
  within('.ego_section') do
  
    find('.uiHeaderActions').click
  
  end
  
  within '#fbSearchResultsBox' do
          
    invited_people = 0
    
    people = parse_people_list(find('.friendBrowserCheckboxContentGrid')['innerHTML'])  
    
    people.each do |person|
            
      if person.has_mutual_friends && ! InvitedFacebookAccount.find_by(facebook_account_id: person.facebook_account_id)
        
        find("##{person.add_button_container_id} .FriendRequestAdd").click       
        InvitedFacebookAccount.create(account_id: @account.id, facebook_account_id: person.facebook_account_id)
       
        invited_people += 1
        
      end          
      
      break if invited_people >= number_of_people_to_invite
      
      sleep rand(2..5)
            
    end
    
  end
   
end


Person = Struct.new(:name, :add_button_container_id, :has_mutual_friends, :facebook_account_id) do
  
  def <=>(other)
    ( self.has_mutual_friends ? 1 : 0 ) <=> ( other.has_mutual_friends ? 1 : 0 )
  end  
  
end

def parse_people_list(html)
  
  doc = Nokogiri::HTML.parse(html)
  
  people = []
  
  doc.css('ul li').each do |li|
    
    person = Person.new
    
    person.name                       = ( li.css('.friendBrowserNameTitle a').first.content rescue '' ).gsub(/(\s)+/,' ').strip    
    person.add_button_container_id    = ( li.css('.friendBrowserAddAsFriend').first['id'] rescue '' ).strip
    person.facebook_account_id        = person.add_button_container_id.scan(/\d+$/)[0]
    person.has_mutual_friends         = ( li.css('.friendBrowserMarginTopTiny').first.content.strip rescue '' ) != ''    
    
    people << person if person.name != '' and person.add_button_container_id != ''
    
  end
  
  people.shuffle.sort.reverse
  
end
