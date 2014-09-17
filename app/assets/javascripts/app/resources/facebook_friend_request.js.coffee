app.factory "FacebookFriendRequest",["$resource", ($resource) ->
  
  $resource "/facebook_friend_requests/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]