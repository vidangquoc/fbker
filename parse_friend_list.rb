#doc = Nokogiri::HTML.parse(File.read('friend_list.txt'))
#friends = []
#doc.css('ul li').each do |li|
#  
#  name = li.css('.friendBrowserNameTitle a').first.content rescue ''
#  name = name.gsub(/\n/, ' ').gsub(/ +/,' ').strip
#  add_button_container_id = li.css('.friendBrowserAddAsFriend').first['id'] rescue ''
#  has_mutual_friends = li.css('.friendBrowserMarginTopTiny').first.content.strip rescue ''
#  has_mutual_friends = has_mutual_friends != ''
#  
#  friends << {name: name, add_button_container_id: add_button_container_id, has_mutual_friends: has_mutual_friends} if name != '' and add_button_container_id != ''
#  
#end

Person = Struct.new(:name, :add_button_container_id, :has_mutual_friends)

def parse_friend_list(html)
  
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

friends = parse_friend_list(File.read('friend_list.txt'))

friends.each {|f| p f.inspect  }              
