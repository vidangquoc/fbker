app.factory 'WebSessionFormDataObject', ->
  
  (data, headersGetter)->
    
    formData = new FormData()
          
    angular.forEach data, (value, key) ->
      
      formData.append 'web_session[' + key + ']', value if value?
    
    delete headersGetter()['Content-Type']

    formData
  
