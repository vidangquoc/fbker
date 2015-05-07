app.factory "UnhandledErrorMessage",["$resource", 'UnhandledErrorMessageFormDataObject', ($resource, UnhandledErrorMessageFormDataObject) ->
  
  $resource "/unhandled_error_messages/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:UnhandledErrorMessageFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: UnhandledErrorMessageFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]