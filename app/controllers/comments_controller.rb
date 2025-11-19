class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_commentable
  before_action :set_comment, only: [:destroy]

  def create
    @comment = @commentable.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to [@commentable], notice: "Comment added successfully."
    else
      # Handle validation errors by redirecting back
      redirect_to [@commentable], alert: "Comment could not be added."
    end
  end

  def destroy
    if @comment.user == current_user # Only allow creators to delete
      @comment.destroy
      redirect_to [@comment.commentable], notice: "Comment deleted successfully."
    else
      redirect_to [@comment.commentable], alert: "You can only delete your own comments."
    end
  end

  private

  def set_commentable
    if params[:post_id].present?
      @commentable = Post.find(params[:post_id])
    else
      # Could add other commentable types (User, etc.) here
      raise ActionController::RoutingError.new('Not Found')
    end
  end

  def set_comment
    @comment = @commentable.comments.find(params[:id])
  end

  def comment_params
    params.require(:comment).permit(:body)
  end

end
