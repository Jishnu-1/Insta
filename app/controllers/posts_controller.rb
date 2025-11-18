class PostsController < ApplicationController
  before_action :set_user
  before_action :set_post, only: [:show, :edit, :update, :destroy, :publish, :archive]

  def index
    scope  = (@user ? @user.posts : Post)
    @posts = scope.order(created_at: :desc)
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
    @post = (@user ? @user.posts.build : Post.new)
    @post.status ||= 'draft'
  end

  def create
    @post = (@user ? @user.posts.build(post_params_without_user) : Post.new(post_params))
    @post.status = 'draft' if @post.status.blank?

    if @post.save
      redirect_to redirect_target(@post), notice: "Post created."
    else
      flash.now[:alert] = "Please correct the errors below."
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    permitted = (@user ? post_params_without_user : post_params)
    if @post.update(permitted)
      redirect_to redirect_target(@post), notice: "Post updated."
    else
      flash.now[:alert] = "Please correct the errors below."
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to (@user ? user_posts_path(@user) : posts_path), notice: "Post deleted."
  end

  # No published_at logic here anymore
  def publish
    @post.status = 'published'
    if @post.save
      redirect_to redirect_target(@post), notice: "Post published."
    else
      redirect_to edit_post_path(@post), alert: "Could not publish post."
    end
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
    @post = @user ? @user.posts.find(params[:id]) : Post.find(params[:id])
  end

  # Strong params
  def post_params
    params.require(:post).permit(:user_id, :title, :body, :status) # removed :published_at
  end

  def post_params_without_user
    params.require(:post).permit(:title, :body, :status)           # removed :published_at
  end

  def redirect_target(post)
    @user ? user_post_path(@user, post) : post_path(post)
  end
end