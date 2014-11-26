app.factory 'FacebookPageFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
    
      value = value || ''
      
      formData.append 'facebook_page[' + key + ']', value
    
    delete headersGetter()['Content-Type']

    formData
  
