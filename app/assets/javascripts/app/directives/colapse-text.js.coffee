app.directive 'colapseText', ->
    
  restrict: 'A'  
  
  link: (scope, elm, attrs) ->                  
    
    elm.tooltip({trigger: 'click', title: attrs.text})
      