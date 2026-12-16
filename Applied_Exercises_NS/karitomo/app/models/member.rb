class Member < ApplicationRecord
  has_many :reservations, dependent: :destroy
  has_many :reservationed, class_name: "Reservation", foreign_key: :rent_id
  has_many :reserved_dates, dependent: :destroy
  has_many :bookmarks, class_name: "Bookmark", foreign_key: :member_id
  has_many :bookmarked, class_name: "Bookmark", foreign_key: :bookmarked_id
  has_many :blocks, class_name: "BlockedMember", foreign_key: :member_id
  has_many :blocked, class_name: "BlockedMember", foreign_key: :blocked_id
  has_many :free_dates_members, dependent: :destroy
  has_many :free_dates, through: :free_dates_members, source: :free_date
  has_many :tags_members, dependent: :destroy
  has_many :tags, through: :tags_members, source: :tag
  has_many :regions_members, dependent: :destroy
  has_many :regions, through: :regions_members, source: :region
  has_many :chats, dependent: :destroy
  has_many :contacts, dependent: :destroy

  has_secure_password

  has_one_attached :profile_picture
  attr_accessor :current_password
  attribute :new_profile_picture
  attribute :remove_profile_picture, :boolean

  validates :profile_picture, presence: { if: -> { new_profile_picture.blank? && !profile_picture.attached? && special_member } }
  validates :name, presence: true, length: { maximum: 16, allow_blank: true }
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP, allow_blank: true}, uniqueness: { case_sensitive: false }
  validates :birthday, comparison: { less_than_or_equal_to: Proc.new {18.year.ago.to_date} }
  validates :password, presence: { if: :current_password }, length: { minimum: 8, maximum: 32, allow_blank: true}
  validates :price, presence: { if: :special_member }, comparison: { greater_than_or_equal_to: 0 , allow_blank: true }
  validates :comment, presence: true, length: { maximum: 500, allow_blank: true }

  validate if: :new_profile_picture do
    if new_profile_picture.respond_to?(:content_type)
      unless new_profile_picture.content_type.in?(ALLOWED_CONTENT_TYPES)
        errors.add(:new_profile_picture, :invalid_image_type)
      end
    else
      errors.add(:new_profile_picture, :invalid)
    end
  end
    

  scope :special, ->(member) { 
    if member.nil? 
      return where(special_member: true)
    end
    blocked_member = BlockedMember.where(blocked_id: member.id).select(:member_id)
    where.not(id: blocked_member).where(special_member: true)
  }

  scope :active, ->{ where("updated_at > ?", 90.day.ago.to_date).order(updated_at: :desc) }

  before_save do
    if new_profile_picture
      self.profile_picture = new_profile_picture
    elsif remove_profile_picture
      self.profile_picture.purge
    end
  end

  def age
    return unless birthday
    (Date.current.strftime('%Y%m%d').to_i - birthday.strftime('%Y%m%d').to_i) / 10_000 # 日付を8桁の整数として扱って頭の2桁つまり、月と日付を除いた年齢部分だけ出力する。
  end

  def reviews_ana
    @review_stars = 0
    @review_count = 0
    reservationed.each do | res |
      res.reviews.each do | rev |
        @review_stars = @review_stars + rev.stars
        @review_count = @review_count + 1
      end
    end
    return @review_count != 0 ? @review_stars / @review_count : 0
  end

  def reviews_count
    @review_count = 0
    reservationed.each do | res |
      res.reviews.each do | rev |
        @review_count = @review_count + 1
      end
    end
    return @review_count
  end


  def reviews_top5
    @review_top5 = []
    @review_count = 0
    reservationed.each do | res |
      res.reviews.each do | rev |
        @review_top5.push(rev)
        @review_count = @review_count + 1
        if @review_count >= 5
          return @review_top5
        end
      end
    end
    return @review_top5
  end

  class << self
    def search(query, sex, tag)
      rel = order(updated_at: :desc)
      if query.present?
        rel = rel.where("name LIKE ?", "%#{query}%")
      end
      if sex.present? && sex != "0"
        rel = rel.where("sex = ?", sex)
      end
      if tag.present? && tag[:tag] != ""
        rel = rel.joins(:tags).where("tags.id = ?", tag[:tag])
      end
      rel
    end
  end
end
