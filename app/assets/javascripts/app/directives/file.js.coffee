app.directive 'file', ->
  
  scope:
    file: '='

  link: (scope, el, attrs) ->
    
    el.on 'change', (event) ->
      
      scope.file = if event.target.files[0] then event.target.files[0] else undefined
      
      scope.$apply()

