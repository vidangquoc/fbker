app.factory "FriendChange",["$resource", 'FriendChangeFormDataObject', ($resource, FriendChangeFormDataObject) ->
  
  $resource "/friend_changes/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:FriendChangeFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: FriendChangeFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]