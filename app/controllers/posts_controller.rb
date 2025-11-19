class PostsController < ApplicationController
  before_action :set_user
  before_action :authenticate_user!, only: [:new, :create, :edit, :update, :destroy, :publish, :archive, :toggle_like]
  before_action :set_post, only: [:show, :edit, :update, :destroy, :publish, :archive, :toggle_like]
  before_action :authorize_post_owner, only: [:edit, :update, :destroy, :publish, :archive]

  def index
    # Show all published posts whether signed in or not (social media feed)
    @posts = Post.where(status: 'published').includes(:user).order(created_at: :desc)
    @show_all_users = true
  end

  def published
    scope  = (@user ? @user.posts : Post)
    @posts = scope.published.order(created_at: :desc)  # no published_at sorting
    render :index
  end

  def drafts
    scope  = (@user ? @user.posts : Post)
    @posts = scope.drafts.order(created_at: :desc)
    render :index
  end

  def new
    if user_signed_in?
      # Always assign post to current user for new post creation
      @user = current_user  # Set @user for form to use nested style
      @post = @user.posts.build
      @post.status ||= 'draft'
    else
      # This shouldn't happen due to authentication filter, but just in case
      redirect_to new_user_session_path, alert: "You must be signed in to create posts."
    end
  end

  def create
    if user_signed_in?
      # Always assign post to current user - prevent user spoofing
      @post = current_user.posts.build(post_params_without_user)
      @post.status = 'draft' if @post.status.blank?

      if @post.save
        redirect_to redirect_target(@post), notice: "Post created."
      else
        flash.now[:alert] = "Please correct the errors below."
        render :new, status: :unprocessable_entity
      end
    else
      # This should not happen since authentication is required, but just in case
      redirect_to new_user_session_path, alert: "You must be signed in to create posts."
    end
  end

  def destroy
    @post.destroy
    redirect_to (@user ? user_posts_path(@user) : posts_path), notice: "Post deleted."
  end


  def publish
    @post.status = 'published'
    if @post.save
      redirect_to redirect_target(@post), notice: "Post published."
    else
      redirect_to edit_post_path(@post), alert: "Could not publish post."
    end
  end

  def toggle_like
    existing_like = Like.find_by(user: current_user, likeable: @post)

    if existing_like
      existing_like.destroy
      notice = "Unliked successfully."
    else
      Like.create(user: current_user, likeable: @post)
      notice = "Liked successfully."
    end

    redirect_to redirect_target(@post), notice: notice
  end

  def archive
    @post.status = 'archived'
    if @post.save
      redirect_to redirect_target(@post), notice: "Post archived."
    else
      redirect_to edit_post_path(@post), alert: "Could not archive post."
    end
  end

  private

  def set_user
    @user = User.find_by(id: params[:user_id]) if params[:user_id].present?
  end

  def set_post
    if @user
      @post = @user.posts.find(params[:id])
    else
      @post = Post.find(params[:id])
    end
  rescue ActiveRecord::RecordNotFound
    flash[:alert] = "Post not found."
    redirect_to posts_path
  end

  def authorize_post_owner
    unless @post.user == current_user
      redirect_to posts_path, alert: "You can only access your own content."
    end
  end

  def requires_ownership?
    ['edit', 'update', 'destroy', 'publish', 'archive'].include?(action_name)
  end

  def post_params
    params.require(:post).permit(:user_id, :title, :body, :status)
  end

  def post_params_without_user
    params.require(:post).permit(:title, :body, :status)
  end

  def redirect_target(post)
    @user ? user_post_path(@user, post) : post_path(post)
  end
end
