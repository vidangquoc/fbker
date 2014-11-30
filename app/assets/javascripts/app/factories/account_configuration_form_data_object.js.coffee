app.factory 'AccountConfigurationFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
    
      value = value || ''
      
      formData.append 'account_configuration[' + key + ']', value
    
    delete headersGetter()['Content-Type']

    formData
  
