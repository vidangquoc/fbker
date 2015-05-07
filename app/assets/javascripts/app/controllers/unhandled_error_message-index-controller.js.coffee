app.controller "UnhandledErrorMessageIndexController", ["$scope", "$window", "$http", "storage", "itemsPerPage", "UnhandledErrorMessage", ($scope, $window, $http, storage, itemsPerPage, UnhandledErrorMessage) ->        
  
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
    
    $scope.edited_unhandled_error_message_id = null
    
    UnhandledErrorMessage.list params, (response) ->
      
      $scope.busy = false
      
      $scope.unhandled_error_messages = response.unhandled_error_messages
      
      $scope.totalItems = response.total_items          
      
    , (response) ->
      
      $scope.busy = false
  
  
  $scope.destroy = (id) ->
  
    confirmed = $window.confirm('Are you sure?')
    
    if confirmed
    
      UnhandledErrorMessage.delete id: id, (response) ->
            
        $scope.list()
  
      
  $scope.list()

  
    
  $scope.add = ->
    
    $scope.active_unhandled_error_message = angular.copy($scope.new_unhandled_error_message)
    
    $scope.edited_unhandled_error_message_id = -1
    
  
  $scope.create = ->
    
    $scope.creating = true
       
    UnhandledErrorMessage.save {}, $scope.active_unhandled_error_message

    , (response) ->
      
      $scope.active_unhandled_error_message = angular.copy($scope.new_unhandled_error_message)
      
      $scope.list()
    
    , (response) ->
      
      $scope.creating = false
      
      $scope.unhandled_error_message_errors=response.data.errors
  
  
  $scope.edit = (unhandled_error_message_id) ->
    
    $scope.edited_unhandled_error_message_id = unhandled_error_message_id        
    
    $scope.active_unhandled_error_message = angular.copy( (unhandled_error_message for unhandled_error_message in $scope.unhandled_error_messages when unhandled_error_message.id is unhandled_error_message_id)[0] )
    
    
  $scope.update = ->
    
    $scope.updating = true
          
    UnhandledErrorMessage.update id: $scope.active_unhandled_error_message.id, $scope.active_unhandled_error_message
    
    , (response) ->          
            
        $scope.updating = false
        
        $scope.edited_unhandled_error_message_id = null
        
        $scope.list()
                  
    , (response) ->
      
      $scope.updating = false
      
      $scope.unhandled_error_message_errors=response.data.errors




]