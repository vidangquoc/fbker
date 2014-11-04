app.controller "StoryIndexController", ["$scope", "$window", "$http", "storage", "itemsPerPage", "Story", ($scope, $window, $http, storage, itemsPerPage, Story) ->        
  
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
    
    $scope.edited_story_id = null
    
    Story.list params, (response) ->
      
      $scope.busy = false
      
      $scope.stories = response.stories
      
      $scope.totalItems = response.total_items          
      
    , (response) ->
      
      $scope.busy = false
  
  
  $scope.destroy = (id) ->
  
    confirmed = $window.confirm('Are you sure?')
    
    if confirmed
    
      Story.delete id: id, (response) ->
            
        $scope.list()
  
      
  $scope.list()

  
    
  $scope.add = ->
    
    $scope.active_story = angular.copy($scope.new_story)
    
    $scope.edited_story_id = -1
    
  
  $scope.create = ->
    
    $scope.creating = true
       
    Story.save {}, story: $scope.active_story

    , (response) ->
      
      $scope.active_story = angular.copy($scope.new_story)
      
      $scope.list()
    
    , (response) ->
      
      $scope.creating = false
      
      $scope.story_errors=response.data.errors
  
  
  $scope.edit = (story_id) ->
    
    $scope.edited_story_id = story_id        
    
    $scope.active_story = angular.copy( (story for story in $scope.stories when story.id is story_id)[0] )
    
    
  $scope.update = ->
    
    $scope.updating = true
          
    Story.update id: $scope.active_story.id, story: $scope.active_story
    
    , (response) ->          
            
        $scope.updating = false
        
        $scope.edited_story_id = null
        
        $scope.list()
                  
    , (response) ->
      
      $scope.updating = false
      
      $scope.story_errors=response.data.errors




]