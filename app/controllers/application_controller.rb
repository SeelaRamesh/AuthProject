class ApplicationController < ActionController::API
    

    include Pundit::Authorization
    

    # Rescue when a policy check fails
    rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

    # Add these after_action checks for safety in dev/test
    after_action :verify_authorized, except: :index, unless: :devise_controller?
    after_action :verify_policy_scoped, only: :index, unless: :devise_controller?




    
    before_action :config_devise_params   ,  if: :devise_controller?



    private 

    def config_devise_params
        # for sign_up
        devise_parameter_sanitizer.permit(:sign_up,keys:[:mobilenumber,:age])

        # for updation 

        devise_parameter_sanitizer.permit(:account_update,keys:[:mobilenumber,:age])
    end


    def current_user
        current_user ||= User.find(doorkeeper_token[:resource_owner_id]) if doorkeeper_token
    end



    def user_not_authorized(exception)
        render json:{error:"You are not authorized to perform that action."}
    end

end
