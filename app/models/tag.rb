class Tag < ApplicationRecord
  has_many :review_tags, dependent: :destroy
  has_many :posts, through: :review_tags

  validates :name, presence: true, uniqueness: true
end
