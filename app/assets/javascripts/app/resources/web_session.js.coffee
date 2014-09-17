app.factory "WebSession",["$resource", ($resource) ->
  
  $resource "/web_sessions/:id", { id: "@id" }
  ,
    update:
      
      method: "PUT"
  
    list:
      
      isArray:false
      
      method:'GET'

]