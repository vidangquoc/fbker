app.factory "Account",["$resource", ($resource) ->
  
  $resource "/accounts/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]