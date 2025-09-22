class Users::RegistrationsController < Devise::RegistrationsController

    def create
        @user = User.new(safe_params)
        debugger
        if @user.save
            render json:{message:"You have successfuly registered",user:@user},status: :created
        else
            render json:{message:@user.errors.full_messages}
        end

    end

    private 

    def safe_params
        params.require(:user).permit(:email,:password,:mobilenumber,:age)
    end

end
