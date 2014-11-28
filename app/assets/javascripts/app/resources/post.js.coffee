app.factory "Post",["$resource", 'PostFormDataObject', ($resource, PostFormDataObject) ->
  
  $resource "/posts/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:PostFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: PostFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]