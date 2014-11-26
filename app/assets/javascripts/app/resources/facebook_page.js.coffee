app.factory "FacebookPage",["$resource", 'FacebookPageFormDataObject', ($resource, FacebookPageFormDataObject) ->
  
  $resource "/facebook_pages/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:FacebookPageFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: FacebookPageFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]