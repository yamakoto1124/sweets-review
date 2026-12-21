class Post < ApplicationRecord
  belongs_to :user #関連付け　一つの投稿は一人のユーザに属する？
  belongs_to :genre #関連付け　１つの投稿は1つのジャンルに属する？

  validates :title, presence: true
  validates :body, presence: true #タイトルとボディを入れてね

  has_many :review_tags, dependent: :destroy
  has_many :tags, through: :review_tags
  has_many :post_comments, dependent: :destroy
  has_one_attached :image

  validates :sweetness, presence: true, inclusion: { in: 1..5 }

def self.looks(search, word)
    if search == "perfect_match"
      Post.where("title LIKE ?", "#{word}")
    elsif search == "forward_match"
      Post.where("title LIKE ?", "#{word}%")
    elsif search == "backward_match"
      Post.where("title LIKE ?", "%#{word}")
    elsif search == "partial_match"
      Post.where("title LIKE ?", "%#{word}%")
    else
      Post.all
    end
  end

  def self.search_by_tag(search, word)
    if search == "perfect_match"
      joins(:tags).where(tags: { name: word }).distinct
    elsif search == "forward_match"
      joins(:tags).where("tags.name LIKE ?", "#{word}%").distinct
    elsif search == "backward_match"
      joins(:tags).where("tags.name LIKE ?", "%#{word}").distinct
    elsif search == "partial_match"
      joins(:tags).where("tags.name LIKE ?", "%#{word}%").distinct
    else
      all
    end
  end
end