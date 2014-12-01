app.factory 'FriendMicroChangeFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
    
      value = value || ''
      
      formData.append 'friend_micro_change[' + key + ']', value
    
    delete headersGetter()['Content-Type']

    formData
  
