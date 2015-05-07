app.directive 'tooltip', ->
  
  link: (scope, element, attr) -> angular.element(element).tooltip title: -> attr.title
    
