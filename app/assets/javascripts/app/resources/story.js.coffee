app.factory "Story",["$resource", 'storyFormDataObject', ($resource, storyFormDataObject) ->
  
  $resource "/stories/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:storyFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: storyFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]