app.factory 'FacebookFriendRequestFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
      
      formData.append 'facebook_friend_request[' + key + ']', value if value?
    
    delete headersGetter()['Content-Type']

    formData
  
