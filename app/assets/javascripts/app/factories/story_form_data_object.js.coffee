app.factory 'StoryFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
    
      value = value || ''
      
      formData.append 'story[' + key + ']', value
    
    delete headersGetter()['Content-Type']

    formData
  
