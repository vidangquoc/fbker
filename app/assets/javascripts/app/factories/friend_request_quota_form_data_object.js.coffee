app.factory 'FriendRequestQuotaFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
      
      formData.append 'friend_request_quota[' + key + ']', value if value?
    
    delete headersGetter()['Content-Type']

    formData
  
