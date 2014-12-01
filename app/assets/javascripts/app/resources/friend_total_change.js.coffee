app.factory "FriendTotalChange",["$resource", 'FriendTotalChangeFormDataObject', ($resource, FriendTotalChangeFormDataObject) ->
  
  $resource "/friend_total_changes/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:FriendTotalChangeFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: FriendTotalChangeFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]