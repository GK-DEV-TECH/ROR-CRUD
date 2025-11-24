class UsersController < ApplicationController
  skip_before_action :verify_authenticity_token
  before_action :set_user, only: %i[ show edit update destroy ]
  before_action :authenticate, only: %i[ index show]

  # GET /users or /users.json
  def index
    @users = User.all.order(created_at: "desc")
    if @users
      render json: @users, status: 200
    else
      render json: { message: "Users not available" }, status: 200
    end
  end

  # GET /users/1 or /users/1.json
  def show
    if @user
      render json: @user, status: 200
    else
      render json: { message: "User not available" }, status: 200
    end
  end

  # GET /users/new
  def new
    @user = User.new
  end

  # GET /users/1/edit
  def edit
  end

  # POST /users or /users.json
  def create
    @user = User.new(user_params)

    respond_to do |format|
      if @user.save
        format.html { redirect_to @user, notice: "User was successfully created." }
        format.json { render :show, status: :created, location: @user }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /users/1 or /users/1.json
  def update
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to @user, notice: "User was successfully updated." }
        format.json { render :show, status: :ok, location: @user }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /users/1 or /users/1.json
  def destroy
    @user.destroy!

    respond_to do |format|
      format.html { redirect_to users_path, status: :see_other, notice: "User was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def login
    user = User.find_by("email = ?", params[:email])
    if user && user.authenticate(params[:password])
      token = jwt_encode(user_id: user.id)
      render json: { user: user, token: token, message: "Authenticated" }, status: 200
    else
      render json: { message: "Your email or password is incorrect" }, status: 422
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def user_params
      params.require(:user).permit(:email, :name, :password, :address, :age)
    end
end
