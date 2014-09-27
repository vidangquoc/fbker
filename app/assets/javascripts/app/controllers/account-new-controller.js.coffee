app.controller "AccountNewController", ["$scope", "$window", "Account", ($scope, $window, Account) ->
  
    
  $scope.save_and_add_another = ->
    
    $scope.back_to_list = false      
    
    $scope.create()
    
    
  $scope.save_and_back_to_list = ->
  
    $scope.back_to_list = true
    
    $scope.create()
    
  
  $scope.create = ->
    
    $scope.saving = true
   
    Account.save {}, account: $scope.account

    , (response) ->
      
      if $scope.back_to_list
    
        $window.location.href = "/accounts"
          
      else
        
        $scope.saving = false
          
        $scope.account = angular.copy($scope.new_account)
    
    , (response) ->
      
      $scope.saving = false
      
      $scope.errors=response.data.errors
      
]       