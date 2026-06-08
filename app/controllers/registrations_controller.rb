class RegistrationsController < ApplicationController
    allow_unauthenticated_access only: [:new, :create]
    def new 
        @user = User.new
    end

    def create
        @user = User.new(user_params)
        if @user.save
            start_new_session_for @user
            redirect_to root_path, notice: "Registration successful. You are now logged in."
        else
            redirect_to new_registration_path, alert: "Registration failed. Please try again."
        end
    end

    private
    def user_params
        params.require(:user).permit(:name, :email_address, :password, :password_confirmation)
    end
end
