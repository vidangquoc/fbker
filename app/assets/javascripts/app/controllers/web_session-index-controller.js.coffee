app.controller "WebSessionIndexController", ["$scope", "$window", "$http", "storage", "itemsPerPage", "WebSession", ($scope, $window, $http, storage, itemsPerPage, WebSession) ->        
  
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
    
    $scope.edited_web_session_id = null
    
    WebSession.list params, (response) ->
      
      $scope.busy = false
      
      $scope.web_sessions = response.web_sessions
      
      $scope.totalItems = response.total_items          
      
    , (response) ->
      
      $scope.busy = false
  
  
  $scope.destroy = (id) ->
  
    confirmed = $window.confirm('Are you sure?')
    
    if confirmed
    
      WebSession.delete id: id, (response) ->
            
        $scope.list()
  
      
  $scope.list()

  
    
  $scope.add = ->
    
    $scope.active_web_session = angular.copy($scope.new_web_session)
    
    $scope.edited_web_session_id = -1
    
  
  $scope.create = ->
    
    $scope.creating = true
       
    WebSession.save {}, web_session: $scope.active_web_session

    , (response) ->
      
      $scope.active_web_session = angular.copy($scope.new_web_session)
      
      $scope.list()
    
    , (response) ->
      
      $scope.creating = false
      
      $scope.web_session_errors=response.data.errors
  
  
  $scope.edit = (web_session_id) ->
    
    $scope.edited_web_session_id = web_session_id        
    
    $scope.active_web_session = angular.copy( (web_session for web_session in $scope.web_sessions when web_session.id is web_session_id)[0] )
    
    
  $scope.update = ->
    
    $scope.updating = true
          
    WebSession.update id: $scope.active_web_session.id, web_session: $scope.active_web_session
    
    , (response) ->          
            
        $scope.updating = false
        
        $scope.edited_web_session_id = null
        
        $scope.list()
                  
    , (response) ->
      
      $scope.updating = false
      
      $scope.web_session_errors=response.data.errors




]