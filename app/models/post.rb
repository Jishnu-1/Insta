class Post < ApplicationRecord

    belongs_to :user

    has_many :comments, as: :commentable, dependent: :destroy
    has_many :likes, as: :likeable, dependent: :destroy

    validates_presence_of :title, :body

    validates :status, inclusion: { in: %w[draft published archived] }
    scope :published, -> { where(status: 'published') }
    scope :drafts, -> { where(status: 'draft') }

end


