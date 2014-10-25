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

  def scroll_page_down(wait_time = 1)
    page.execute_script "window.scrollBy(0,10000)"
    sleep wait_time
  end
  
  def inject_jquery_on_page
    page.execute_script File.read( Rails.root.join 'features','support','jquery.js' )
    page.execute_script "jQuery.noConflict();"
  end

  def scroll_to_and_click(element)
    page.execute_script("window.scrollTo(#{element.native.location.x}, #{element.native.location.y - 200})")
    element.click
  end
  
  def scroll_to_element(element, offset_top = 200)
    page.execute_script("window.scrollTo(#{element.native.location.x}, #{element.native.location.y - offset_top})")
  end

  private
  
  def show_element(target)
    page.execute_script(" $('##{target}, [name=#{target}]').show() ")
  end
  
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
  
  def with_internet_access_lock
    
    if !@session.nil? && !@session.parent_session_id.nil?
      
      lock = InternetLock.new(@session.parent_session_id)
      
      lock.get_lock(@session.id)
      
      begin
        
        yield
        
      ensure
        
        lock.release_lock(@session.id)
        
      end
      
    else
      
      yield

    end
    
  end
  
  def with_element_not_found_handler
    
    begin
  
     yield
    
    rescue Capybara::ElementNotFound => e
      
      SystemMessage.save_message('error', e.message)
      
    end
    
  end
  
  def inject_wait_button_on_page
    
    div_html = File.read(Rails.root.join('features/support/html/handle_facebook_incoming_friend_requests.html')).gsub(/\n/,'')
    
    page.execute_script <<-SCRIPT
      
      jQuery('body').append("#{div_html}")
      
      jQuery('#handleOrderButton').mouseenter(function(){
        jQuery('#handle_requests_order').show()
      })
    
    SCRIPT
    
    while page.all('#handle_requests_order').length == 0
      sleep 2
    end
    
  end
  
  def wait(options={})
    
    dev_time = options.fetch(:dev){ (3..5) }
    pro_time = options.fetch(:pro){ (60..180) }
    
    dev_time = dev_time.is_a?(Range) ? (dev_time.begin*10 .. dev_time.end*10) : (dev_time*10 .. dev_time*10)
    pro_time = pro_time.is_a?(Range) ? (pro_time.begin*10 .. pro_time.end*10) : (pro_time*10 .. pro_time*10)
    
    if Rails.env.production? or Rails.env.test?
      
      sleep rand(pro_time)/10.0
      
    else
      
      sleep rand(dev_time)/10.0
      
    end
    
  end
  
  def wait_for_session_to_stop
    
    while @session.running?
      sleep 1
    end
    
  end

end

module FacebookerGroupActions
  
  def facebook_login
    
    with_internet_access_lock do
    
      visit 'https://facebook.com' if ! is_on_facebook?
      
      if !@account.get_facebook_cookies.empty?
     
        expire_cookies
        
        @account.get_facebook_cookies.each do |cookie|
          create_cookie cookie['name'], cookie['value'], cookie.except('name', 'value')
        end
        
        visit 'https://facebook.com'
        
      end
      
      page_loaded?
      
      if is_on_facebook_login?
      
        fillin 'email', @account.email
        fillin 'pass', @account.facebook_password
        check 'persist_box'
        
        within('#loginbutton') do
          find('input[type=submit]').click
        end
    
      end
                  
      page_loaded?
      
      @account.set_facebook_cookies(get_me_the_cookies)
      
    end
    
  end
  
  def facebook_logout
    
    page.all('ul[role=navigation]').first.all('a._1ayn').last.click
    
    within('#userNavigationMenu') do
      within('#logout_form') do
        page.all('input[type=submit]').first.click
      end
    end
    
    is_facebook_login_loaded # wait for logging out to be completed
    
  end  
    
end

World(ShowMeTheCookies)
World(FacebookerActions)
World(FacebookerHelpers)
World(FacebookerFunctions)
World(FacebookerGroupActions)