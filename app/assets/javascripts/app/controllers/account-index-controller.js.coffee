app.controller "AccountIndexController", ["$scope", "$window", "$http", "storage", "itemsPerPage", "Account", ($scope, $window, $http, storage, itemsPerPage, Account) ->        
  
  storage.bind( $scope, 'params', { storeName: $window.location.pathname + '_list_params', defaultValue: { perPage: itemsPerPage, currentPage: 1, sorting: {column: '', order: '' }, search:{} } } )
  
  $scope.selectedPage = $scope.params.currentPage
  
  $scope.search_params = $scope.params.search
    
  $scope.changePage = (pageNo) ->
    
    $scope.params.currentPage = pageNo
    
    $scope.list()
  
  
  $scope.search = ->
    
    $scope.params.search = $scope.search_params
         
    $scope.params.currentPage = $scope.selectedPage = 1
    
    $scope.list()
    
    
  $scope.sort = (sorted_column, order) ->
    
    $scope.params.sorting.column = sorted_column
    
    $scope.params.sorting.order = order
    
    $scope.params.currentPage = $scope.selectedPage = 1
         
    $scope.list()
     
     
  $scope.list = ->
    
    params = {
      
      page: $scope.params.currentPage
      
      per_page: $scope.params.perPage
      
      sorted_column: $scope.params.sorting.column
      
      sorting_order: $scope.params.sorting.order
      
      search: JSON.stringify($scope.params.search)
      
    }
    
    $scope.busy = true
    
    $scope.edited_account_id = null
    
    Account.list params, (response) ->
      
      $scope.busy = false
      
      $scope.accounts = response.accounts
      
      $scope.totalItems = response.total_items          
      
    , (response) ->
      
      $scope.busy = false
  
  
  $scope.destroy = (id) ->
  
    confirmed = $window.confirm('Are you sure?')
    
    if confirmed
    
      Account.delete id: id, (response) ->
            
        $scope.list()
  
      
  $scope.list()

  
    
  $scope.add = ->
    
    $scope.active_account = angular.copy($scope.new_account)
    
    $scope.edited_account_id = -1
    
  
  $scope.create = ->
    
    $scope.creating = true
       
    Account.save {}, account: $scope.active_account

    , (response) ->
      
      $scope.active_account = angular.copy($scope.new_account)
      
      $scope.list()
    
    , (response) ->
      
      $scope.creating = false
      
      $scope.account_errors=response.data.errors
  
  
  $scope.edit = (account_id) ->
    
    $scope.edited_account_id = account_id        
    
    $scope.active_account = angular.copy( (account for account in $scope.accounts when account.id is account_id)[0] )
    
    
  $scope.update = ->
    
    $scope.updating = true
          
    Account.update id: $scope.active_account.id, account: $scope.active_account
    
    , (response) ->          
            
        $scope.updating = false
        
        $scope.edited_account_id = null
        
        $scope.list()
                  
    , (response) ->
      
      $scope.updating = false
      
      $scope.account_errors=response.data.errors
      

  $scope.start_session = (account, session_type) ->
    
    jQuery.get '/accounts/' + account.id + '/web_sessions/start?session_type=' + session_type
      
    .success (response)->

      account[session_type] = response.session_id
      
      $scope.$digest()

  
  $scope.stop_session  = (account, session_type) ->
    
    jQuery.get '/web_sessions/' + account[session_type] + '/stop'
    
    .success (response)->
      
      account[session_type] = null
      
      $scope.$digest()

  
  $scope.stop_registering_email = (account, success) ->
    
    jQuery.get '/web_sessions/' + account['email_register'] + '/stop_registering_email?success=' + success
    
    .success (response)->
      
      account['email_register'] = null
      
      for acc, index in $scope.accounts when acc.id == account.id
        
        $scope.accounts[index] = response
      
      $scope.$digest()
      
    
  $scope.stop_registering_facebook = (account, success) ->
    
    jQuery.get '/web_sessions/' + account['facebook_register'] + '/stop_registering_facebook?success=' + success
    
    .success (response)->
      
      account['facebook_register'] = null
      
      for acc, index in $scope.accounts when acc.id == account.id
        
        $scope.accounts[index] = response
      
      $scope.$digest()
  
  
  $scope.stop_facebook_clean_outgoing_friend_requests_manually = (account, success) ->
    
    jQuery.get '/web_sessions/' + account['facebook_clean_outgoing_friend_requests_manually'] + '/stop_facebook_clean_outgoing_friend_requests_manually?success=' + success
    
    .success (response)->
      
      account['facebook_clean_outgoing_friend_requests_manually'] = null
      
      $scope.$digest()
  
  $scope.poller = {account_id: 0}
      
]