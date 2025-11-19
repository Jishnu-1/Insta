class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

    has_many :posts, :dependent => :destroy
    has_many :comments, dependent: :destroy # comments made by user
    has_many :likes, dependent: :destroy # likes given by user

    # Devise's validatable module handles: presence, uniqueness, format of email
    # Custom validations for name only
    validates_presence_of :name
    validates_length_of :name, :maximum => 100

    # Keep email normalization for existing functionality
    before_validation :normalize_email

    private

    def normalize_email
      self.email = email.to_s.strip.downcase if email
    end



end
