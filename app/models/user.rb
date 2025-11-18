class User < ApplicationRecord

    has_many :posts, :dependent => :destroy

    before_validation :normalize_name_and_email
    validates_presence_of :name, :email

    validates_length_of :name,  :maximum => 100
    validates_length_of :email, :maximum => 19

    
    EMAIL_REGEX = /\A[^@\s]+@[^@\s]+\.[^@\s]+\z/
    validates_format_of :email, :with => EMAIL_REGEX, :message => "is not a valid email"

    validates_uniqueness_of :email, :case_sensitive => false

    private

    def normalize_name_and_email
    
      self.name  = name.to_s.strip.squeeze(" ")
      self.email = email.to_s.strip.downcase
    end



end
