app.factory "AccountConfiguration",["$resource", 'AccountConfigurationFormDataObject', ($resource, AccountConfigurationFormDataObject) ->
  
  $resource "/account_configurations/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:AccountConfigurationFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: AccountConfigurationFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]