app.controller "SystemConfigurationIndexController", ["$scope", "$window", "$http", "storage", "itemsPerPage", "SystemConfiguration", ($scope, $window, $http, storage, itemsPerPage, SystemConfiguration) ->        
  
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
    
    $scope.edited_system_configuration_id = null
    
    SystemConfiguration.list params, (response) ->
      
      $scope.busy = false
      
      $scope.system_configurations = response.system_configurations
      
      $scope.totalItems = response.total_items          
      
    , (response) ->
      
      $scope.busy = false
  
  
  $scope.destroy = (id) ->
  
    confirmed = $window.confirm('Are you sure?')
    
    if confirmed
    
      SystemConfiguration.delete id: id, (response) ->
            
        $scope.list()
  
      
  $scope.list()

  
    
  $scope.add = ->
    
    $scope.active_system_configuration = angular.copy($scope.new_system_configuration)
    
    $scope.edited_system_configuration_id = -1
    
  
  $scope.create = ->
    
    $scope.creating = true
       
    SystemConfiguration.save {}, system_configuration: $scope.active_system_configuration

    , (response) ->
      
      $scope.active_system_configuration = angular.copy($scope.new_system_configuration)
      
      $scope.list()
    
    , (response) ->
      
      $scope.creating = false
      
      $scope.system_configuration_errors=response.data.errors
  
  
  $scope.edit = (system_configuration_id) ->
    
    $scope.edited_system_configuration_id = system_configuration_id        
    
    $scope.active_system_configuration = angular.copy( (system_configuration for system_configuration in $scope.system_configurations when system_configuration.id is system_configuration_id)[0] )
    
    
  $scope.update = ->
    
    $scope.updating = true
          
    SystemConfiguration.update id: $scope.active_system_configuration.id, system_configuration: $scope.active_system_configuration
    
    , (response) ->          
            
        $scope.updating = false
        
        $scope.edited_system_configuration_id = null
        
        $scope.list()
                  
    , (response) ->
      
      $scope.updating = false
      
      $scope.system_configuration_errors=response.data.errors




]