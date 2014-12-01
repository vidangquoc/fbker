app.factory 'FriendTotalChangeFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
    
      value = value || ''
      
      formData.append 'friend_total_change[' + key + ']', value
    
    delete headersGetter()['Content-Type']

    formData
  
