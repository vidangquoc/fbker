app.controller "FacebookPageIndexController", ["$scope", "$window", "$http", "storage", "itemsPerPage", "FacebookPage", ($scope, $window, $http, storage, itemsPerPage, FacebookPage) ->        
  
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
    
    $scope.edited_facebook_page_id = null
    
    FacebookPage.list params, (response) ->
      
      $scope.busy = false
      
      $scope.facebook_pages = response.facebook_pages
      
      $scope.totalItems = response.total_items          
      
    , (response) ->
      
      $scope.busy = false
  
  
  $scope.destroy = (id) ->
  
    confirmed = $window.confirm('Are you sure?')
    
    if confirmed
    
      FacebookPage.delete id: id, (response) ->
            
        $scope.list()
  
      
  $scope.list()

  
    
  $scope.add = ->
    
    $scope.active_facebook_page = angular.copy($scope.new_facebook_page)
    
    $scope.edited_facebook_page_id = -1
    
  
  $scope.create = ->
    
    $scope.creating = true
       
    FacebookPage.save {}, $scope.active_facebook_page

    , (response) ->
      
      $scope.active_facebook_page = angular.copy($scope.new_facebook_page)
      
      $scope.list()
    
    , (response) ->
      
      $scope.creating = false
      
      $scope.facebook_page_errors=response.data.errors
  
  
  $scope.edit = (facebook_page_id) ->
    
    $scope.edited_facebook_page_id = facebook_page_id        
    
    $scope.active_facebook_page = angular.copy( (facebook_page for facebook_page in $scope.facebook_pages when facebook_page.id is facebook_page_id)[0] )
    
    
  $scope.update = ->
    
    $scope.updating = true
          
    FacebookPage.update id: $scope.active_facebook_page.id, $scope.active_facebook_page
    
    , (response) ->          
            
        $scope.updating = false
        
        $scope.edited_facebook_page_id = null
        
        $scope.list()
                  
    , (response) ->
      
      $scope.updating = false
      
      $scope.facebook_page_errors=response.data.errors




]