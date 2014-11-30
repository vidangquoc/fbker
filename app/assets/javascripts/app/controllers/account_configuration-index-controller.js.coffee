app.controller "AccountConfigurationIndexController", ["$scope", "$window", "$http", "storage", "itemsPerPage", "AccountConfiguration", ($scope, $window, $http, storage, itemsPerPage, AccountConfiguration) ->        
  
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
    
    $scope.edited_account_configuration_id = null
    
    AccountConfiguration.list params, (response) ->
      
      $scope.busy = false
      
      $scope.account_configurations = response.account_configurations
      
      $scope.totalItems = response.total_items          
      
    , (response) ->
      
      $scope.busy = false
  
  
  $scope.destroy = (id) ->
  
    confirmed = $window.confirm('Are you sure?')
    
    if confirmed
    
      AccountConfiguration.delete id: id, (response) ->
            
        $scope.list()
  
      
  $scope.list()

  
    
  $scope.add = ->
    
    $scope.active_account_configuration = angular.copy($scope.new_account_configuration)
    
    $scope.edited_account_configuration_id = -1
    
  
  $scope.create = ->
    
    $scope.creating = true
       
    AccountConfiguration.save {}, $scope.active_account_configuration

    , (response) ->
      
      $scope.active_account_configuration = angular.copy($scope.new_account_configuration)
      
      $scope.list()
    
    , (response) ->
      
      $scope.creating = false
      
      $scope.account_configuration_errors=response.data.errors
  
  
  $scope.edit = (account_configuration_id) ->
    
    $scope.edited_account_configuration_id = account_configuration_id        
    
    $scope.active_account_configuration = angular.copy( (account_configuration for account_configuration in $scope.account_configurations when account_configuration.id is account_configuration_id)[0] )
    
    
  $scope.update = ->
    
    $scope.updating = true
          
    AccountConfiguration.update id: $scope.active_account_configuration.id, $scope.active_account_configuration
    
    , (response) ->          
            
        $scope.updating = false
        
        $scope.edited_account_configuration_id = null
        
        $scope.list()
                  
    , (response) ->
      
      $scope.updating = false
      
      $scope.account_configuration_errors=response.data.errors




]