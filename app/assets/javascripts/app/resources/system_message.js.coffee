app.factory "SystemMessage",["$resource", ($resource) ->
  
  $resource "/system_messages/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]