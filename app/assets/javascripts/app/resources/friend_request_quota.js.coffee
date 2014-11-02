app.factory "FriendRequestQuota",["$resource", ($resource) ->
  
  $resource "/friend_request_quota/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]