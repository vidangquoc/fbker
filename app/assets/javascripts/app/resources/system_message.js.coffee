app.factory "SystemMessage",["$resource", 'SystemMessageFormDataObject', ($resource, SystemMessageFormDataObject) ->
  
  $resource "/system_messages/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:SystemMessageFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: SystemMessageFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]