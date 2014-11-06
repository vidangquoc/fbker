app.factory 'storyFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
      
      formData.append 'story[' + key + ']', value if value?
    
    delete headersGetter()['Content-Type']

    formData
  
