app.factory 'PostFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
    
      value = value || ''
      
      formData.append 'post[' + key + ']', value
    
    delete headersGetter()['Content-Type']

    formData
  
