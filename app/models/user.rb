class User < ApplicationRecord
  has_secure_password
  has_one_attached :avatar

  enum :role, { user: 0, moderator: 1 }
  
  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  
  has_many :active_follows, class_name: "Follow", foreign_key: "follower_id", dependent: :destroy
  has_many :passive_follows, class_name: "Follow", foreign_key: "following_id", dependent: :destroy
  
  has_many :following, through: :active_follows, source: :following
  has_many :followers, through: :passive_follows, source: :follower
  
  validates :email, presence: true, uniqueness: true
  validates :name, presence: true
  validates :password, presence: true, length: { minimum: 6 }, if: -> { new_record? || !password.nil? }
  
  def follow(user)
    active_follows.create(following_id: user.id)
  end
  
  def unfollow(user)
    active_follows.find_by(following_id: user.id)&.destroy
  end
  
  def following?(user)
    following.include?(user)
  end
end


