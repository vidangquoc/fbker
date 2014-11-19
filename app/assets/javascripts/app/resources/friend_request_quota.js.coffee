app.factory "FriendRequestQuota",["$resource", 'FriendRequestQuotaFormDataObject', ($resource, FriendRequestQuotaFormDataObject) ->
  
  $resource "/friend_request_quota/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:FriendRequestQuotaFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: FriendRequestQuotaFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]