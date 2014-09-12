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
      

  $scope.register_email = (account)->
    
    account.registering_email = true
    
    jQuery.get '/accounts/' + account.id + '/register_email'
      
    .success (response)->
      
      account.registering_email = false
           
      for account, index in $scope.accounts when account.id == account.id
               
        $scope.accounts[index] = response            
      
      $scope.$digest()
  
  $scope.stop_registering_email = (account, success) -> 
    
    jQuery.ajax
      beforeSend: (request) ->      
          request.setRequestHeader("X-CSRF-TOKEN", jQuery("meta[name=\"csrf-token\"]").attr("content"))
      method: 'post'
      url: '/accounts/' + account.id + '/stop_registering_email'
      data: $.param success:success
      
    
  $scope.register_facebook = (account)->
    
    account.registering_facebook = true
    
    jQuery.get '/accounts/' + account.id + '/register_facebook'
      
    .success (response)->
      
      account.registering_facebook = false
           
      for account, index in $scope.accounts when account.id == account.id
               
        $scope.accounts[index] = response
      
      $scope.$digest()
  
  $scope.stop_registering_facebook = (account, success) ->
    
    jQuery.ajax
      beforeSend: (request) ->      
        request.setRequestHeader("X-CSRF-TOKEN", jQuery("meta[name=\"csrf-token\"]").attr("content"))  
      method: 'post'
      url: '/accounts/' + account.id + '/stop_registering_facebook'
      data: $.param success:success
      
  
  $scope.add_facebook_friends = (account) ->
    
    account.adding_facebook_friends = true
    
    jQuery.get '/accounts/' + account.id + '/add_facebook_friends'
      
    .success (response)->

      account.adding_facebook_friends = false
      
      $scope.$digest()
      
  
  $scope.login_facebook = (account) ->
    
    account.logging_in_facebook = true
    
    jQuery.get '/accounts/' + account.id + '/login_facebook'
      
    .success (response)->          

      account.logging_in_facebook = false
      
      $scope.$digest()
      
  $scope.stop_login_facebook = (account) ->
    
    jQuery.get '/accounts/' + account.id + '/stop_login_facebook'
      
      
  $scope.login_hotmail = (account) ->
    
    account.logging_in_hotmail = true
    
    jQuery.get '/accounts/' + account.id + '/login_hotmail'
      
    .success (response)->

      account.logging_in_hotmail = false
      
      $scope.$digest()
      
  $scope.stop_login_hotmail = (account) ->
    
    jQuery.get '/accounts/' + account.id + '/stop_login_hotmail'
      
  
  $scope.clean_facebook_pending_requests = (account) ->
    
    account.cleaning_facebook_pending_requests = true
    
    jQuery.get '/accounts/' + account.id + '/facebook_friend_requests/clean_pending_requests'
      
    .success (response)->

      account.cleaning_facebook_pending_requests = false
      
      $scope.$digest()
      
  $scope.stop_cleaning_facebook_pending_requests = (account) ->
    
    jQuery.get '/accounts/' + account.id + '/facebook_friend_requests/stop_cleaning_pending_requests'
      
]