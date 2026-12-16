class Reservation < ApplicationRecord
  has_many :reserved_dates, dependent: :destroy
  has_many :chats, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :reports, dependent: :destroy

  belongs_to :member, class_name: "Member", foreign_key: :member_id
  belongs_to :rent, class_name: "Member", foreign_key: :rent_id

  validates :meeting_at, presence: true
  validates :rent, presence: true
  validates :hours, presence: true
  validates :comment, presence: true, length: { maximum: 200 }
  validate do
    unless (hours >= 1) && (hours <= 24)
      errors.add(:hours, :over_or_under_hour)
    end
  end
  validate do
    if rent == member
      errors.add(:base, :rent_and_member)
    end
  end

  def get_status
    case status
    when 0 then 
      if meeting_at <= Time.current
        self.status = 3
        save
        get_status
      end
      return "予約済み(未承認)"
    when 1 then
      if meeting_at <= Time.current
        self.status = 4
        save
        get_status
      end 
      return "成立(決済済み)"
    when 2 then 
      return "NG"
    when 3 then 
      return "終了済み(事前未承認)"
    when 4 then
      return "終了済み"
    when 5 then
      return "キャンセル済み"
    when 6 then
      return "キャンセル済み(管理者)"
    when 7 then
      if meeting_at <= Time.current
        self.status = 4
        save
        get_status
      end 
      return "成立(未決済)"
    end
    return "取得失敗"
  end
  
end
