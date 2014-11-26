app.factory "Story",["$resource", 'StoryFormDataObject', ($resource, StoryFormDataObject) ->
  
  $resource "/stories/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:StoryFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: StoryFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]