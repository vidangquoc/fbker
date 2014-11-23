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
    
    
  $scope.start_session = (session_type) ->
    
    jQuery.get '/accounts/' + $scope.account.id + '/web_sessions/start?session_type=' + session_type
      
    .success (response)->

      $scope.account[session_type] = response.session_id
      
      $scope.$digest()
      
  
  $scope.stop_session  = (session_type) ->
    
    jQuery.get '/web_sessions/' + $scope.account[session_type] + '/stop'
    
    .success (response)->
      
      $scope.account[session_type] = null
      
      $scope.$digest()
      
  
  $scope.stop_registering_email = (success) ->
    
    jQuery.get '/web_sessions/' + $scope.account['email_register'] + '/stop_registering_email?success=' + success
    
    .success (response)->
      
      $scope.account['email_register'] = null
      
      $scope.account = response
      
      $scope.$digest()
      
      
  $scope.stop_registering_email2 = (success) ->
    
    jQuery.get '/web_sessions/' + $scope.account['email2_register'] + '/stop_registering_email2?success=' + success
    
    .success (response)->
      
      $scope.account['email2_register'] = null
      
      $scope.account = response
      
      $scope.$digest()
        
]