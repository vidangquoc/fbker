app.controller "AccountEditController", ["$scope", "$window", "Account" ,($scope, $window, Account) ->
    
  $scope.save_and_continue = ->        
    
    $scope.back_to_list = false
    
    $scope.update()
    
    
  $scope.save_and_back_to_list = ->
    
    $scope.back_to_list = true
    
    $scope.update()
    
                            
  $scope.update = ->
    
    $scope.saving = true
          
    Account.update id: $scope.account.id, account: $scope.account
    
    , (response) ->          
      
      if $scope.back_to_list
    
        $window.location.href = "/accounts"
        
      else
        
        $scope.saving = false
                  
    , (response) ->
      
      $scope.saving = false
      
      $scope.errors=response.data.errors
      
      
  $scope.reset = ->
    
    $scope.account = angular.copy($scope.original_account)
    
]