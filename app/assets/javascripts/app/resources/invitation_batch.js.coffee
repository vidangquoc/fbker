app.factory "InvitationBatch",["$resource", ($resource) ->
  
  $resource "/invitation_batches/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]