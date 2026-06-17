class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  
  validates :content, presence: true, length: { minimum: 1, maximum: 280 }
  validates :user_id, presence: true
end
