class UsersController < ApplicationController
  before_action :set_user, only: [:show, :edit, :update, :destroy]
  before_action :authenticate_user!, only: [:edit, :update, :destroy]
  before_action :authorize_current_user, only: [:edit, :update, :destroy]

  def index
    @users = User.order(created_at: :desc)
  end


  def show
  end


  def new
    @user = User.new
  end


  def create
    @user = User.new(user_params)

    if @user.save
      redirect_to @user, notice: "User created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end


  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to @user, notice: "User updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end


  def destroy
    @user.destroy
    redirect_to users_path, notice: "User deleted."
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def authorize_current_user
    unless @user == current_user
      redirect_to users_path, alert: "You can only edit your own profile."
    end
  end

  def user_params
    params.require(:user).permit(:name, :email)
  end
end
