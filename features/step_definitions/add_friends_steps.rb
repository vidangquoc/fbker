Given(/^I have an account$/) do
  @email = 'dangquocvi@gmail.com'
  @password = 'vidaica.vidaica'
end

Then(/^Then program can login with the count and add (\d+) friends$/) do |number_of_people_to_invite|
  
  #visit 'https://facebook.com'
  #
  #fillin 'email', @email
  #fillin 'pass', @password
  #click 'u_0_l'  
  #
  #within('.ego_section') do
  #
  #  find('.uiHeaderActions').click
  #
  #end
  #
  #within '#fbSearchResultsBox' do
  #        
  #  invited_people = 0
  #  
  #  parse_people_list(find('.friendBrowserCheckboxContentGrid')['innerHTML']).shuffle.each do |person|
  #    
  #    if person.has_mutual_friends
  #      
  #      find("##{person.add_button_container_id} .FriendRequestAdd").click
  #      
  #      invited_people += 1            
  #      
  #    end
  #    
  #    break if invited_people >= number_of_people_to_invite.to_i
  #    
  #    sleep 1
  #          
  #  end
  #  
  #end
  #
  #sleep 5
  #
end


Person = Struct.new(:name, :add_button_container_id, :has_mutual_friends)

def parse_people_list(html)
  
  doc = Nokogiri::HTML.parse(html)
  
  people = []
  
  doc.css('ul li').each do |li|
    
    person = Person.new
    
    person.name                       = ( li.css('.friendBrowserNameTitle a').first.content rescue '' ).gsub(/(\s)+/,' ').strip    
    person.add_button_container_id    = li.css('.friendBrowserAddAsFriend').first['id'] rescue ''
    person.has_mutual_friends         = ( li.css('.friendBrowserMarginTopTiny').first.content.strip rescue '' ) != ''    
    
    people << person if person.name != '' and person.add_button_container_id != ''
    
  end
  
  people
  
end
