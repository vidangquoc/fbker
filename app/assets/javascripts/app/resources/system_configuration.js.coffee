app.factory "SystemConfiguration",["$resource", ($resource) ->
  
  $resource "/system_configurations/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]