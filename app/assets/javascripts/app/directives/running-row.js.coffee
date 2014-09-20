app.directive 'runningRow', ->
    
  restrict: 'A'  
  
  link: (scope, elm, attrs) ->    
    
    scope.$watch attrs.ngModel, (value)->
      
      parent = angular.element( elm.closest('tbody').get(0) || elm.closest('table') )
      
      if value == null or value == -1              
        
        parent.prepend(elm)
        
      else
        
        elm.insertAfter( parent.contents("tr["+ attrs.trIdentity + "=" + value + "]") )
           
   