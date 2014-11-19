app.factory "SystemConfiguration",["$resource", 'SystemConfigurationFormDataObject', ($resource, SystemConfigurationFormDataObject) ->
  
  $resource "/system_configurations/:id", { id: "@id" }
  ,
  
    save:
      
      method: "POST"
      
      transformRequest:SystemConfigurationFormDataObject
      
    update:
      
      method: "PUT"
      
      transformRequest: SystemConfigurationFormDataObject
  
    list:
      
      isArray:false
      
      method:'GET'

]