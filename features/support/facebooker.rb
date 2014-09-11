module FacebookerActions
  
  def fillin(field, value)
    fill_in field, :with  => value
  end
  
  def select(select_field_name, value)
    page.select(value.to_s, :from => select_field_name)
  end
  
  def select_by_value(select_field_id, value)
    within("##{select_field_id}") do
      find("option[value='#{value}']").click
    end
  end
  
  def click(target)
    click_on target
  end  
   
  def check_bootstrap_button(target)
   
    page.execute_script(%{
                                                  
      var target_elm = $('##{target}, [name=#{target}]');
      
      if( target_elm.length != 1 ) throw ('None or multi elements exist with id or name "#{target}"');
            
      if ( !target_elm.is(':checked') )  target_elm.closest('label.btn').click();
        
    })
    
  end
  
  def uncheck_bootstrap_button(target)
    
    page.execute_script(%{
                                                  
      var target_elm = $('##{target}, [name=#{target}]');
      
      if( target_elm.length != 1 ) throw ('None or multi elements exist with id or name "#{target}"');
           
      if (target_elm.is(':checked'))  target_elm.closest('label.btn').click();
                          
    })
    
  end
  
  def scroll_page_down(scroll_times = 3, wait_time = 1)
    scroll_times.times do
      page.execute_script "window.scrollBy(0,1000)"
      sleep wait_time
    end
  end
  
  def inject_jquery_on_page
    page.execute_script File.read( Rails.root.join 'features','support','jquery.js' )
    page.execute_script "jQuery.noConflict();"
  end
  
  private
  
  def show_element(target)
    page.execute_script(" $('##{target}, [name=#{target}]').show() ")
  end
  
  #def signin(user)
  #  post '/foo', data: "here"
  #  last_response.body.should contain("Hello World")
  #end
  
end

module FacebookerHelpers
  
  def has_error_on(field_name, error_type)
    page.should have_css("##{field_name}_#{error_type}_error")    
  end
  
  def has_tag_with_text(tag,text)
    page.should have_xpath("//#{tag}[text()='#{text}']")
  end
  
  def has_tag_with_attributes(tag,attributes_hash)    
    page.should have_xpath("//#{tag}[#{ attributes_hash.map{|attr, value| "@#{attr}='#{value}'" }.join(" and ") }]")
  end
  
  def not_have_tag_with_attributes(tag,attributes_hash, container_selector = nil)
    page.should_not have_xpath("//#{container_selector.nil? ? '' : container_selector } #{tag}[#{ attributes_hash.map{|attr, value| "@#{attr}='#{value}'" }.join(" and ") }]")
  end
  
  def has_link(attributes_hash)
    has_tag_with_attributes('a',attributes_hash)
  end
  
  def not_have_link(attributes_hash, container_selector = nil)
    not_have_tag_with_attributes('a',attributes_hash, container_selector)
  end
  
  def find_tag_with_attributes(tag,attributes_hash)    
    find(:xpath, "//#{tag}[#{ attributes_hash.map{|attr, value| "@#{attr}='#{value}'" }.join(" and ") }]")
  end
  
  def has_tag_with_id(tag, id)
    page.should have_css "#{tag}##{id}"
  end  
  
end

module FacebookerFunctions
  
  def get_ids(class_name, id_attribute = 'data-id')
    page.all(".#{class_name}").map { |item| item[id_attribute] }.select{ |val| !val.blank? }.map(&:to_i)
  end
  
  def get_id(element_id, id_attribute = 'data-id')
    find("##{element_id}")[id_attribute].to_i
  end
  
  def get_text(element_id)
    find("##{element_id}").text()
  end
  
  def get_value(element_id)
    find("##{element_id}")['value']
  end
  
  def get_attribute_values(class_name, attribute_name)
    page.all(".#{class_name}").map { |item| item[attribute_name] }
  end
  
  def ajax_complete?   
    page.document.should have_selector("body.ajax-completed")    
  end
  
  def get_texts(class_name)
    page.all(".#{class_name}").map { |item| item.text() }
  end
  
  def facebook_welcome_page?
    current_url.include?('welcome')
  end

    
end

module FacebookerGroupActions
  
  def login_facebook(account)
    
    visit 'https://facebook.com'
  
    fillin 'email', account.email
    fillin 'pass', account.facebook_password
    
    within('#loginbutton') do
      find('input[type=submit]').click
    end    
    
  end
  
  def logout_facebook
    
    within('ul[role=navigation]') do
      page.all('a._1ayn').last.click
    end
    
    within('#userNavigationMenu') do
      within('#logout_form') do
        page.all('input[type=submit]').first.click
      end
    end
    
  end
  
  def open_facebook_friends_dropdown
    
    within('#fbRequestsJewel') do
      find('a.jewelButton').click
    end
    
  end
  
  def to_facebook_home
    
    click_facebook_navigation_item(1)
    
  end
  
  def to_facebook_profile
    
    click_facebook_navigation_item(0)
    
  end
    
  def from_facebook_home_to_friends_page
    
    page.all('.ego_section .uiHeaderActions').first.click   
  
  end

  def to_facebook_outgoing_friend_request_page

    visit 'https://www.facebook.com/friends/requests/?fcref=jwl&outgoing=1'

  end
  
  def to_facebook_friend_requests_page
    visit 'https://www.facebook.com/friends/requests/?fcref=ffb'
  end

  private
  
  def click_facebook_navigation_item(index)
    within('ul[role=navigation]') do
      page.all('a._1ayn')[index].click
    end
  end
  
  
end



World(FacebookerActions)
World(FacebookerHelpers)
World(FacebookerFunctions)
World(FacebookerGroupActions)