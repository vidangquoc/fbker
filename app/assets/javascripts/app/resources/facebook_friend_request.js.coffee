app.factory "FacebookFriendRequest",["$resource", 'FacebookFriendRequestFormDataObject', ($resource, FacebookFriendRequestFormDataObject) ->
  
  $resource "/facebook_friend_requests/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:FacebookFriendRequestFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: FacebookFriendRequestFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]