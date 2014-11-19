app.factory 'SystemMessageFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
      
      formData.append 'system_message[' + key + ']', value if value?
    
    delete headersGetter()['Content-Type']

    formData
  
