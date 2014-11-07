class DriversController < ApplicationController
  def test
    request.headers.each {|e| Rails.logger.error e }
  end 
end
