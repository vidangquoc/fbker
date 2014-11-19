app.factory "WebSession",["$resource", 'WebSessionFormDataObject', ($resource, WebSessionFormDataObject) ->
  
  $resource "/web_sessions/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:WebSessionFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: WebSessionFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]