app.directive 'actionList', ->
    
  restrict: 'A'
  
  link: (scope, elm, attrs) ->
    
    elm.children('a:first-child').click ->
      
      $(this).siblings().toggle();