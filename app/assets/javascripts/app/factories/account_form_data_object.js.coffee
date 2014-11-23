app.factory 'AccountFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
      
      formData.append 'account[' + key + ']', value if value?
    
    delete headersGetter()['Content-Type']

    formData
  
