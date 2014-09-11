module Parser
  
  #def parse_facebook_received_friend_request_list(html)
  #
  #  doc = Nokogiri::HTML.parse(html)
  #  
  #  requests = []
  #  
  #  doc.css('ul li').each do |li|
  #    
  #    request = FriendRequest.new
  #    
  #    request.name                       = ( li.css('div.requestStatusBlock span.title a').first.content rescue '' ).gsub(/(\s)+/,' ').strip    
  #    request.facebook_account_id        = li.css('.requestStatus').first['id'].scan(/^\d+/)[0] rescue ''
  #    
  #    requests << request if request.name != '' and request.facebook_account_id != ''
  #    
  #  end
  #  
  #  requests
  #  
  #end
  
  #def parse_facebook_people_list_on_facebook_welcome_page
  #
  #  people = []
  #
  #  within '#welcome_dashboard' do
  #            
  #    people = parse_facebook_people_list(find('.friendBrowserCheckboxContentGrid')['innerHTML'], :welcome)  
  #    
  #  end
  #  
  #  people
  #  
  #end
  
  #def parse_facebook_people_list_on_facebook_friends_page
  #  
  #  people = []
  #
  #  within '#fbSearchResultsBox' do
  #            
  #    people = parse_facebook_people_list(find('.friendBrowserCheckboxContentGrid')['innerHTML'])  
  #    
  #  end
  #  
  #  people
  #  
  #end
    
  #def parse_facebook_people_list(html, source = :friends_page)
  #  
  #  doc = Nokogiri::HTML.parse(html)
  #  
  #  people = []
  #  
  #  doc.css('ul li').each do |li|
  #    
  #    person = Person.new
  #    
  #    person.name                       = ( li.css('.friendBrowserNameTitle a').first.content rescue '' ).gsub(/(\s)+/,' ').strip    
  #    person.add_button_container_id    = ( li.css('.friendBrowserAddAsFriend').first['id'] rescue '' ).strip
  #    person.facebook_account_id        = person.add_button_container_id.scan(/\d+$/)[0]
  #    
  #    mutual_friends_css                = source == :friends_page ? '.friendBrowserMarginTopTiny' : '.friendBrowserContentAlignMiddle div.fsm.fwn.fcg'
  #    person.has_mutual_friends         = ( li.css(mutual_friends_css).first.content.strip rescue '' ) != ''    
  #    
  #    people << person if person.name != '' and person.add_button_container_id != ''
  #    
  #  end
  #  
  #  people.shuffle.sort.reverse
  #  
  #end

  #def parse_facebook_outgoing_requests
  #  
  #  doc = Nokogiri::HTML.parse(find('#content')['innerHTML'])
  #
  #  requests_container = doc.at_css('.ruUserBox').parent rescue nil
  #
  #  facebook_account_ids = []
  #
  #  requests_container.css('.ruUserBox').each do |div|
  #
  #    facebook_account_id        = div.css('.FriendRequestOutgoing input[type=button]').first['data-profileid'].strip rescue ''
  #
  #    facebook_account_ids << facebook_account_id if facebook_account_id != ''
  #
  #  end if ! requests_container.nil?
  #
  #  facebook_account_ids
  #
  #end
  
  #Person = Struct.new(:name, :add_button_container_id, :has_mutual_friends, :facebook_account_id) do
  #
  #  def <=>(other)
  #    ( self.has_mutual_friends ? 1 : 0 ) <=> ( other.has_mutual_friends ? 1 : 0 )
  #  end  
  #  
  #end  

end

World Parser