class AccountsController < ApplicationController
  
  #load_and_authorize_resource
  
  def index
    
    respond_to do |format|
      
      format.html
      
      format.json do              
        
        params[:search] = JSON.parse( params[:search] )
        
        result = search(Account, params)        

        render json: "{\"accounts\": #{result[:query].to_json(methods: [:new_friends_per_day])}, \"total_items\": #{result[:count]} }"
        
      end
      
    end
    
  end
  


  def new
    @account = Account.new
  end
  
  def create    
    respond_with Account.create(account_params)    
  end

  def edit
    @account = Account.find(params[:id])
  end

  def update    
    respond_with Account.update(params[:id], account_params)    
  end
  
  def destroy
    respond_with Account.destroy(params[:id])   
  end
  
  private
  
  def account_params
    params.require(:account).permit([
                                     :email,
                                     :email_password,
                                     :email_exist,
                                     :email2,
                                     :email2_password,
                                     :email2_exist,
                                     :facebook_account_exist,
                                     :facebook_password,
                                     :facebook_profile_name,
                                     :facebook_ready_for_polling,
                                     :ready_for_friend_request,
                                     :new_friend_invitation_warnings,
                                     :new_to_facebook,
                                     :first_name,
                                     :last_name,
                                     :number_of_friends,
                                     :phone,
                                     :alternate_email,
                                     :country,
                                     :zipcode,
                                     :birthday,
                                     :gender,
                                     :country_code,
                                     :friend_requests_quota_per_day,
                                     :friend_requests_restricted
                                     ])
  end
    
end
