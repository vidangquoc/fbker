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

  $scope.registering_email_for_accounts = {}
  
  $scope.register_email = (account_id)->
    
    $scope.registering_email_for_accounts[account_id] = true
    
    jQuery.ajax
    
      url: '/accounts/' + account_id + '/register_email'
      
    .success (response)->          
           
      for account, index in $scope.accounts when account.id == account_id
               
        $scope.accounts[index] = response            
      
      $scope.$digest()
  
  $scope.stop_registering_email = (account_id, success) ->
    
    $scope.registering_email_for_accounts[account_id] = false
    
    jQuery.ajax
      beforeSend: (request) ->      
          request.setRequestHeader("X-CSRF-TOKEN", jQuery("meta[name=\"csrf-token\"]").attr("content"))  
      method: 'post'
      url: '/accounts/' + account_id + '/stop_registering_email'
      data: $.param success:success
      
    
  $scope.registering_facebook_for_accounts = {}
  
  $scope.register_facebook = (account_id)->
    
    $scope.registering_facebook_for_accounts[account_id] = true
    
    jQuery.ajax
    
      url: '/accounts/' + account_id + '/register_facebook'
      
    .success (response)->          
           
      for account, index in $scope.accounts when account.id == account_id
               
        $scope.accounts[index] = response            
      
      $scope.$digest()
  
  $scope.stop_registering_facebook = (account_id, success) ->
    
    $scope.registering_facebook_for_accounts[account_id] = false
    
    jQuery.ajax
      beforeSend: (request) ->      
          request.setRequestHeader("X-CSRF-TOKEN", jQuery("meta[name=\"csrf-token\"]").attr("content"))  
      method: 'post'
      url: '/accounts/' + account_id + '/stop_registering_facebook'
      data: $.param success:success
      
  
  $scope.adding_facebook_friends_for_accounts = {}
  
  $scope.add_facebook_friends = (account_id) ->
    
    $scope.adding_facebook_friends_for_accounts[account_id] = true
    
    jQuery.ajax
    
      url: '/accounts/' + account_id + '/add_facebook_friends'
      
    .success (response)->          

      $scope.adding_facebook_friends_for_accounts[account_id] = false
      
      $scope.$digest()
  
    
  $scope.logging_in_facebook_accounts = {}
  
  $scope.login_facebook = (account_id) ->
    
    $scope.logging_in_facebook_accounts[account_id] = true
    
    jQuery.ajax
    
      url: '/accounts/' + account_id + '/login_facebook'
      
    .success (response)->          

      $scope.logging_in_facebook_accounts[account_id] = false
      
      $scope.$digest()
      
  $scope.stop_login_facebook = (account_id) ->
    
    jQuery.ajax
    
      url: '/accounts/' + account_id + '/stop_login_facebook'
      
  
  $scope.logging_in_hotmail_accounts = {}
  
  $scope.login_hotmail = (account_id) ->
    
    $scope.logging_in_hotmail_accounts[account_id] = true
    
    jQuery.ajax
    
      url: '/accounts/' + account_id + '/login_hotmail'
      
    .success (response)->          

      $scope.logging_in_hotmail_accounts[account_id] = false
      
      $scope.$digest()
      
  $scope.stop_login_hotmail = (account_id) ->
    
    jQuery.ajax
    
      url: '/accounts/' + account_id + '/stop_login_hotmail'
      
  
  $scope.clean_facebook_pending_requests = (account) ->
    
    account.cleaning_facebook_pending_requests = true
    
    jQuery.ajax
    
      url: '/accounts/' + account.id + '/invited_facebook_accounts/clean_pending_requests'
      
    .success (response)->

      account.cleaning_facebook_pending_requests = false
      
      account.facebook_pending_requests_page_ready_for_parsing = false
      
      $scope.$digest()
  
  #$scope.mark_facebook_pending_requests_page_as_ready_for_parsing = (account)->
  #  
  #  account.facebook_pending_requests_page_ready_for_parsing = true
  #  
  #  jQuery.ajax
  #  
  #    url: '/accounts/' + account.id + '/invited_facebook_accounts/mark_facebook_pending_requests_page_as_ready_for_parsing'
      
  $scope.stop_cleaning_facebook_pending_requests = (account) ->
    
    jQuery.ajax
    
      url: '/accounts/' + account.id + '/invited_facebook_accounts/stop_cleaning_pending_requests'
      
]