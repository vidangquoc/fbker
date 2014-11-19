app.factory 'SystemConfigurationFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
      
      formData.append 'system_configuration[' + key + ']', value if value?
    
    delete headersGetter()['Content-Type']

    formData
  
