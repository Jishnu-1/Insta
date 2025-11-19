class LikesController < ApplicationController
  def toggle
    likeable = find_likeable
    user = current_user_or_default

    existing_like = Like.find_by(user: user, likeable: likeable)

    if existing_like
      existing_like.destroy
      notice = "Unliked successfully."
    else
      Like.create(user: user, likeable: likeable)
      notice = "Liked successfully."
    end

    redirect_to likeable, notice: notice
  end

  private

  def find_likeable
    if params[:post_id].present?
      Post.find(params[:post_id])
    else
      # Could add other likeable types here in future
      raise ActionController::RoutingError.new('Not Found')
    end
  end

  def current_user_or_default
    User.find_or_create_by(name: "Anonymous User", email: "anon@example.com")
  end
end
