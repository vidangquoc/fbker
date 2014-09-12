require 'test_helper'

class WebSessionsControllerTest < ActionController::TestCase
  test "should get stop" do
    get :stop
    assert_response :success
  end

end
