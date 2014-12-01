app.factory "FriendMicroChange",["$resource", 'FriendMicroChangeFormDataObject', ($resource, FriendMicroChangeFormDataObject) ->
  
  $resource "/friend_micro_changes/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:FriendMicroChangeFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: FriendMicroChangeFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]