app.factory 'UnhandledErrorMessageFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
    
      value = value || ''
      
      formData.append 'unhandled_error_message[' + key + ']', value
    
    delete headersGetter()['Content-Type']

    formData
  
