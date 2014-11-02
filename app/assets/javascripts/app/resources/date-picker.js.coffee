app.directive 'datePicker', ->
  
  require: '?ngModel'
    
  link: ($scope, elm, attr, ngModelCtrl) ->
    
    format = if attr.datePicker == '' then 'yy-mm-dd' else attr.datePicker
    

    elm.datepicker
      dateFormat: format
      onSelect: (dateText)->
        updateModel(dateText)


    updateModel = (dateText) ->
      $scope.$apply ->
        ngModelCtrl.$setViewValue(dateText)
